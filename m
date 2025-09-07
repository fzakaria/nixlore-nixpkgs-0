From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krename: re-init at 5.0.60
Date: Sun, 07 Sep 2025 14:33:30 +0000
Message-ID: <440935.rc2328709964@nixpkgs.nixlore.dev>
In-Reply-To: <440935.rc2328707222@nixpkgs.nixlore.dev>
References: <440935@nixpkgs.nixlore.dev> <440935.rc2328707222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440935#discussion_r2328709964
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  taglib,
> +  exiv2,
> +  podofo,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "krename";
> +  version = "5.0.60";

Hello, I agree with you, but refering to the documentation https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning, the version value should be `5.0.60-unstable-2025-09-02`.
