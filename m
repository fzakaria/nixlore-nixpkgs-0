From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.paddlepaddle: update dependencies
Date: Fri, 06 Mar 2026 01:55:09 +0000
Message-ID: <495096.rc2893352877@nixpkgs.nixlore.dev>
In-Reply-To: <495096.patch.6131c6757d5f@nixpkgs.nixlore.dev>
References: <495096@nixpkgs.nixlore.dev> <495096.patch.6131c6757d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495096#discussion_r2893352877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -133,6 +135,7 @@ buildPythonPackage {
>    passthru.updateScript = ./update.sh;
>  
>    meta = {
> +    broken = true;

```suggestion
```
