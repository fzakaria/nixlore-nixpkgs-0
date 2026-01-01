From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptolyzer: 1.0.0 -> 1.0.2
Date: Thu, 01 Jan 2026 12:32:44 +0000
Message-ID: <475731.rc2656327828@nixpkgs.nixlore.dev>
In-Reply-To: <475731.rc2656073547@nixpkgs.nixlore.dev>
References: <475731@nixpkgs.nixlore.dev> <475731.rc2656073547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475731#discussion_r2656327828
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -56,6 +56,10 @@ buildPythonPackage rec {
>      urllib3
>    ];
>  
> +  pythonRelaxDeps = [
> +    "cryptoparser"

I thought this was a normal thing and the [`pythonRelaxDepsHook` section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook) doesn't state that it's not preferred. Are there any sources that say otherwise?
