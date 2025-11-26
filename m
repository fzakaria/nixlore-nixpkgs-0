From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.langchain-core: 1.0.7 -> 1.1.0; python3Packages.langchain-tests: 1.0.1 -> 1.0.2; python3Packages.anthropic: 0.71.0 -> 0.75.0; python3Packages.langchain-anthropic: 1.0.0 -> 1.2.0
Date: Wed, 26 Nov 2025 14:55:24 +0000
Message-ID: <464062.rc2565325829@nixpkgs.nixlore.dev>
In-Reply-To: <464062.patch.fb86236f64e3@nixpkgs.nixlore.dev>
References: <464062@nixpkgs.nixlore.dev> <464062.patch.fb86236f64e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464062#discussion_r2565325829
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -34,14 +34,14 @@
>  
>  buildPythonPackage rec {
>    pname = "anthropic";
> -  version = "0.71.0";
> +  version = "0.74.1";

```suggestion
  version = "0.75.0";
```
