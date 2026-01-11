From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vanilla-wiiu: init at 0-unstable-2026-09-22
Date: Sun, 11 Jan 2026 13:21:00 +0000
Message-ID: <479026.rc2679537399@nixpkgs.nixlore.dev>
In-Reply-To: <479026.patch.9b41094db005@nixpkgs.nixlore.dev>
References: <479026@nixpkgs.nixlore.dev> <479026.patch.9b41094db005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479026#discussion_r2679537399
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanilla-wiiu/package.nix b/pkgs/by-name/va/vanilla-wiiu/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    rev = "418e5e206786de2482864a0ec3a59742a33b6623";
> +    hash = "sha256-kAv/PetD6Ia5NzmYMWWyWQll1P+N2bL/zaV9ATiGVV0=";
> +    leaveDotGit = true;
> +  };
> +in
> +stdenv.mkDerivation {
> +  pname = "vanilla-wiiu";
> +  version = "0.0.0";

```suggestion
  version = "0-unstable-2026-01-02";
```
