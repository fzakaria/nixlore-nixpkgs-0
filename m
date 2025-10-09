From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Thu, 09 Oct 2025 22:21:12 +0000
Message-ID: <450455.rc2418079661@nixpkgs.nixlore.dev>
In-Reply-To: <450455.patch.e228980722f1@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev> <450455.patch.e228980722f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#discussion_r2418079661
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stoat-desktop/package.nix b/pkgs/by-name/st/stoat-desktop/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  electron,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "stoat-desktop";
> +  version = "1.1.9";
> +
> +  src = fetchzip {

why not fetchFromGitHub?
