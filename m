From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycli: 1.31.2 -> 1.41.2
Date: Sat, 13 Dec 2025 16:56:40 +0000
Message-ID: <462486.rc2616413263@nixpkgs.nixlore.dev>
In-Reply-To: <462486.patch.de3f5b944e32@nixpkgs.nixlore.dev>
References: <462486@nixpkgs.nixlore.dev> <462486.patch.de3f5b944e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462486#discussion_r2616413263
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
> @@ -34,9 +34,11 @@ python3Packages.buildPythonApplication rec {
>        click
>        configobj
>        cryptography
> +      llm
>        paramiko
>        prompt-toolkit
>        pyaes

From the changelog:
> Switch from pyaes to pycryptodomex as it seems to be more actively maintained.
```suggestion
```
