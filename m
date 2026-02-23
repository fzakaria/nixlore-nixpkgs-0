From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Mon, 23 Feb 2026 12:42:51 +0000
Message-ID: <489889.c3944548598@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-3944548598
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron @jopejoe1: do I get this right that options like `nixpkgs.config.perlPackageOverrides or (p: {})` would be affected, and that this should be a non issue, because the default now becomes part of `nixpkgs.config`?

If that is all I'm inclined to vote merge. I'm not approving this pull request yet, as I really do not feel that I understand the internals of nixpkgs well enough to confidently make that vote. (sorry @jopejoe1)
