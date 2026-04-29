From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: fix documentation eval error
Date: Wed, 29 Apr 2026 23:56:23 +0000
Message-ID: <514899.c4348363395@nixpkgs.nixlore.dev>
In-Reply-To: <514899@nixpkgs.nixlore.dev>
References: <514899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514899#issuecomment-4348363395
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was surprised about that too, but this is why: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/build.nix#L8-L20

It's a freeformType, so the attributes within only exist if something sets them.
