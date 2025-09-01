From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: 1.2.14 -> 2.0.0
Date: Mon, 01 Sep 2025 17:54:39 +0000
Message-ID: <436403.rc2314415878@nixpkgs.nixlore.dev>
In-Reply-To: <436403.patch.579483f46e9a@nixpkgs.nixlore.dev>
References: <436403@nixpkgs.nixlore.dev> <436403.patch.579483f46e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436403#discussion_r2314415878
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -52,7 +57,7 @@ python3Packages.buildPythonApplication rec {
>    passthru.tests.version = callPackage ./version-test.nix { inherit version; };
>  
>    meta = {
> -    description = "Frontend of pulseaudio's routing capabilities, mimicking voicemeeter's workflow";
> +    description = "A pulseaudio and pipewire audio mixer inspired by voicemeeter";

```suggestion
    description = "Pulseaudio and pipewire audio mixer inspired by voicemeeter";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
