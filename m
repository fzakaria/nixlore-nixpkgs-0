From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openthread-border-router: 0-unstable-2025-06-12 -> 2026.06.0
Date: Thu, 04 Jun 2026 16:16:03 +0000
Message-ID: <528019.rc3357406099@nixpkgs.nixlore.dev>
In-Reply-To: <528019.patch.62ba9cde43f7@nixpkgs.nixlore.dev>
References: <528019@nixpkgs.nixlore.dev> <528019.patch.62ba9cde43f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528019#discussion_r3357406099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -5,26 +5,23 @@
> [...]
> +  version = "2026.06.0";
>  
>    src = fetchFromGitHub {
>      owner = "openthread";
>      repo = "ot-br-posix";
> -    rev = "thread-reference-20250612";
> -    hash = "sha256-lPMMLtbPu9NpDcBCZE6XID7u1maCAhkZiSDEyFq7yvg=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
