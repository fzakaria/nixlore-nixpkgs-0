From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: 1.5.3 -> 1.6.0
Date: Mon, 16 Nov 2026 18:27:01 +0000
Message-ID: <588941.rc4589767915@nixpkgs.nixlore.dev>
In-Reply-To: <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
References: <588941@nixpkgs.nixlore.dev> <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588941#discussion_r4589767915
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -69,10 +73,12 @@ buildPythonPackage rec {
>    ];
>  
>    meta = {
> -    changelog = "https://github.com/joblib/joblib/releases/tag/${version}";
> +    changelog = "https://github.com/joblib/joblib/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/joblib/joblib/releases/tag/${finalAttrs.src.tag}";
```
final nit!
