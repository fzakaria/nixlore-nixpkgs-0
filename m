From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: use toFile instead of passAsFile
Date: Tue, 24 Mar 2026 08:10:37 +0000
Message-ID: <502719.c4116196139@nixpkgs.nixlore.dev>
In-Reply-To: <502719@nixpkgs.nixlore.dev>
References: <502719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502719#issuecomment-4116196139
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, of course. Replacing uses of `passAsFile` doesn't have a one-size-fits-all solution so it's manual labour - most of my relevant commits/PRs mention `__structuredAttrs` explicitly, but this one unfortunately didn't.
