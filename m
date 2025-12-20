From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_rebuild_Nixos_due_to_Emacs_org_ELPA_package_u?= =?utf-8?q?navailable_upstream?=
Date: Sat, 20 Dec 2025 06:14:35 +0000
Message-ID: <465282.c3677457794@nixpkgs.nixlore.dev>
In-Reply-To: <465282@nixpkgs.nixlore.dev>
References: <465282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465282#issuecomment-3677457794
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We deal with this fallback in
> 
> [nixpkgs/pkgs/applications/editors/emacs/elisp-packages/fetchelpa.nix](https://github.com/NixOS/nixpkgs/blob/68f48a6295d7c9e1086b6122f255194874bd0c83/pkgs/applications/editors/emacs/elisp-packages/fetchelpa.nix#L16)
>
> , which seems broken now. Needs further investigation.

OK. `urls` was broken by recent improvement of `fetchurl`.  See https://github.com/NixOS/nixpkgs/pull/464475#issuecomment-3650406931. It has been fixed in the latest `nixos-unstable`.
