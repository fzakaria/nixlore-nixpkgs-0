From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spinners: migrate to pyproject
Date: Thu, 06 Aug 2026 18:51:37 +0000
Message-ID: <549190.rc3731237887@nixpkgs.nixlore.dev>
In-Reply-To: <549190.rc3715539036@nixpkgs.nixlore.dev>
References: <549190@nixpkgs.nixlore.dev> <549190.rc3715539036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549190#discussion_r3731237887
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spinners/default.nix b/pkgs/development/python-modules/spinners/default.nix
> @@ -2,18 +2,24 @@
> [...]
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "0zz2z6dpdjdq5z8m8w8dfi8by0ih1zrdq0caxm1anwhxg2saxdhy";
> +    pname = "spinners";
> +    inherit (finalAttrs) version;

@MiniHarinn actually we talked with @dotlambda about this, see https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-2318421051
