From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Wed, 30 Jul 2025 14:18:14 +0000
Message-ID: <428701.rc2242862410@nixpkgs.nixlore.dev>
In-Reply-To: <428701.rc2237363033@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev> <428701.rc2237363033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#discussion_r2242862410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanban-bash/package.nix b/pkgs/by-name/ka/kanban-bash/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  fetchpatch2,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  writableTmpDirAsHomeHook,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "kanban.bash";
> +  version = "0-unstable-2024-10-17";

They have no tags, yet 😅
