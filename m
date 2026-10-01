From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 01 Oct 2026 13:03:43 +0000
Message-ID: <556957.rc4155648630@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r4155648630
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "materia-theme-transparent";
> +  version = "0-unstable-2021-03-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "ckissane";
> +    repo = "materia-theme-transparent";
> +    rev = "c5d95bbddd59a717bfc4976737af429a89ba74e0";
> +    hash = "sha256-dHcwPTZFWO42wu1LbtGCMm2w/YHbjSUJnRKcaFllUbs=";

This is `materia-theme`'s hash, so the fork is never fetched and this builds from `nana-4/materia-theme`. Correct hash: `sha256-SuBt3DOVgxZdkcKWMysDF5S4A4y/VHZwRUmvtx8w52s=`.
