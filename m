From: "amaanq" <amaanq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tree-sitter:_0.25.10_=E2=86=92_0.26.3?=
Date: Mon, 09 Feb 2026 06:02:27 +0000
Message-ID: <482787.rc2780775789@nixpkgs.nixlore.dev>
In-Reply-To: <482787.patch.60bdfa51c889@nixpkgs.nixlore.dev>
References: <482787@nixpkgs.nixlore.dev> <482787.patch.60bdfa51c889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482787#discussion_r2780775789
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -8,6 +8,7 @@
>    runCommand,
>    which,
>    rustPlatform,
> +  libclang,

`bindgenHook` already provides libclang so I think this can be dropped
