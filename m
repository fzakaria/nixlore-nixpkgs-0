From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.anthropic: 0.109.1 -> 1.6.0
Date: Thu, 17 Sep 2026 20:42:02 +0000
Message-ID: <564043.rc4041269543@nixpkgs.nixlore.dev>
In-Reply-To: <564043.patch.570c8a450647@nixpkgs.nixlore.dev>
References: <564043@nixpkgs.nixlore.dev> <564043.patch.570c8a450647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564043#discussion_r4041269543
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
> @@ -15,20 +15,24 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "llm-anthropic";
> -  version = "0.25.1";
> +  version = "0.28";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
