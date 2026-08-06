From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.subarulink: 0.7.19 -> 0.7.21
Date: Thu, 06 Aug 2026 20:06:29 +0000
Message-ID: <549430.rc3731604096@nixpkgs.nixlore.dev>
In-Reply-To: <549430.patch.8771dbc7504d@nixpkgs.nixlore.dev>
References: <549430@nixpkgs.nixlore.dev> <549430.patch.8771dbc7504d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549430#discussion_r3731604096
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subarulink/default.nix b/pkgs/development/python-modules/subarulink/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "subarulink";
> -  version = "0.7.19";
> +  version = "0.7.21";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.12";

https://github.com/G-Two/subarulink/compare/v0.7.19...v0.7.21#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R14

```suggestion
  disabled = pythonOlder "3.14";
```

Was updated to 3.14 in upstream
