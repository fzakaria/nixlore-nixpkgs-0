From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Tue, 14 Jul 2026 16:35:04 +0000
Message-ID: <541022.rc3580876776@nixpkgs.nixlore.dev>
In-Reply-To: <541022@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3580876776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwclient/default.nix b/pkgs/development/python-modules/mwclient/default.nix
> @@ -23,6 +24,20 @@ buildPythonPackage rec {
>      sha256 = "sha256-qnWVQEG1Ri0z4RYmmG/fxYrlIFFf/6PnP5Dnv0cZb5I=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/mwclient/mwclient/commit/c84daef36f44dd542ab0f126d11053fe579c991a.patch";

Where is this commit from, as it doesn't belong to any branch? Maybe link to a PR?
Also, might be nice to set a `name`.
