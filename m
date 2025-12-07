From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamburger: init at 0-unstable-2026-03-21
Date: Sun, 07 Dec 2025 15:04:33 +0000
Message-ID: <468672.rc2596370175@nixpkgs.nixlore.dev>
In-Reply-To: <468672.patch.5d7bf305e7c6@nixpkgs.nixlore.dev>
References: <468672@nixpkgs.nixlore.dev> <468672.patch.5d7bf305e7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468672#discussion_r2596370175
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamburger/package.nix b/pkgs/by-name/ha/hamburger/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hamburger";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "Davit-G";
> +    repo = "Hamburger";
> +    rev = "2ce592c165b00aaf42edaa0af7aed0cbe7df27fe";

nit: 
```suggestion
  tag = "v${finalAttrs.version}";
 ```
