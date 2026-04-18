From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.airthings-cloud: 0.2.0 -> 0.3.0
Date: Sat, 18 Apr 2026 22:40:13 +0000
Message-ID: <511108.rc3105947525@nixpkgs.nixlore.dev>
In-Reply-To: <511108.patch.7883e3a5b34e@nixpkgs.nixlore.dev>
References: <511108@nixpkgs.nixlore.dev> <511108.patch.7883e3a5b34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511108#discussion_r3105947525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airthings-cloud/default.nix b/pkgs/development/python-modules/airthings-cloud/default.nix
> @@ -31,8 +30,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Python module for Airthings";
>      homepage = "https://github.com/Danielhiversen/pyAirthings";
> -    changelog = "https://github.com/Danielhiversen/pyAirthings/releases/tag/${version}";
> -    license = with lib.licenses; [ mit ];
> +    changelog = "https://github.com/Danielhiversen/pyAirthings/releases/tag/${finalAttrs.tag.src}";

```suggestion
    changelog = "https://github.com/Danielhiversen/pyAirthings/releases/tag/${finalAttrs.tag}";
```
