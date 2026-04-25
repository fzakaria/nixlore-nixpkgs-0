From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veila: init at 0.4.0
Date: Sat, 25 Apr 2026 09:35:14 +0000
Message-ID: <511803.rc3141767594@nixpkgs.nixlore.dev>
In-Reply-To: <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
References: <511803@nixpkgs.nixlore.dev> <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511803#discussion_r3141767594
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veila/package.nix b/pkgs/by-name/ve/veila/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pam,
> +  wayland,
> +  libxkbcommon,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "veila";
> +  version = "0.1.4";

https://github.com/naurissteins/Veila/releases/tag/0.1.5

Don't you want to update? Be sure to change the commit message and PR title as well.
