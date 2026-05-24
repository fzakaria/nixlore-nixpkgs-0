From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qtile{,-extras}: 0.35.0 -> 0.36.0
Date: Sun, 24 May 2026 10:29:11 +0000
Message-ID: <523156.rc3294265887@nixpkgs.nixlore.dev>
In-Reply-To: <523156.patch.83b8ff5ad360@nixpkgs.nixlore.dev>
References: <523156@nixpkgs.nixlore.dev> <523156.patch.83b8ff5ad360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523156#discussion_r3294265887
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -167,15 +162,16 @@ buildPythonPackage (finalAttrs: {
>      xvfb
>    ];
>  
> +  pytestFlags = [
> +    "--reruns 3"
> +    "--reruns-delay 5"

Likewise here - there are 2 flaky tests that maybe are worth reenabling with these flags.
