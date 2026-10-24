From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Sat, 24 Oct 2026 21:37:09 +0000
Message-ID: <578265.rc4368603324@nixpkgs.nixlore.dev>
In-Reply-To: <578265.patch.88d4f582a982@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev> <578265.patch.88d4f582a982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#discussion_r4368603324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
> @@ -28,14 +31,15 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "posthog";
> -  version = "7.71.0";
> +  version = "7.75.11";
>    pyproject = true;
> +  __structuredAttrs = true;

```suggestion
```
That's the default for Python packages.
