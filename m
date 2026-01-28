From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Wed, 28 Jan 2026 14:09:32 +0000
Message-ID: <483445.c3811533402@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-3811533402
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I aggree that check for new packages should be implemented via nixpkgs-vet, but what about existing packages? I think its a nice way to do that in overlay instead of every derivation. Yeah also we can't have rebuilds during migration to by-name, good news that there < 2000 packages to be migrated to by-name left
