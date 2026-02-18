From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 9.0.5 -> 9.2.0
Date: Wed, 18 Feb 2026 22:49:01 +0000
Message-ID: <491896.rc2824822348@nixpkgs.nixlore.dev>
In-Reply-To: <491896.patch.a31d5264705b@nixpkgs.nixlore.dev>
References: <491896@nixpkgs.nixlore.dev> <491896.patch.a31d5264705b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491896#discussion_r2824822348
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
> @@ -87,6 +87,7 @@ pythonPackages.buildPythonApplication rec {
>        gst-python
>        opencv4
>        zstandard
> +      pythonPackages.ollama

I'm prefixing `pythonPackages` on purpose here, since we have `ollama` in scope from the inputs.

`pythonPackages.ollama` is now a required dependency and we need `ollama` in order to ship an ollama instance with alpaca.
