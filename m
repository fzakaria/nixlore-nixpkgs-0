From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Tue, 15 Sep 2026 16:41:07 +0000
Message-ID: <556957.rc4017998252@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r4017998252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "materia-theme";
> +  version = "20210322";
> +
> +  src = fetchFromGitHub {
> +    owner = "nana-4";
> +    repo = "materia-theme";
> +    rev = "v${finalAttrs.version}";

We should use tag here
