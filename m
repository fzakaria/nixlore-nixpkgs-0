From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.withPackages: add withDocs, withSources and expose texliveFullWithDocs at top level
Date: Sat, 04 Apr 2026 09:28:10 +0000
Message-ID: <497867.c4186834543@nixpkgs.nixlore.dev>
In-Reply-To: <497867@nixpkgs.nixlore.dev>
References: <497867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497867#issuecomment-4186834543
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `buildEnv` has just been merged into staging, which means `.overrideAttrs { withDocs = true; }` is now feasible, and clearly the correct way to go. It just requires a bit of restructuring inside `build-tex-env.nix`. The only practical problem is that staging and master are quite out of sync, so I'll need to wait before I can make a safe PR.
