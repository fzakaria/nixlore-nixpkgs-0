From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioslimproto: 3.1.7 -> 3.1.8
Date: Sat, 04 Apr 2026 03:29:50 +0000
Message-ID: <506292.rc3035045396@nixpkgs.nixlore.dev>
In-Reply-To: <506292.patch.403fdd30b6b7@nixpkgs.nixlore.dev>
References: <506292@nixpkgs.nixlore.dev> <506292.patch.403fdd30b6b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506292#discussion_r3035045396
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
> @@ -8,21 +8,21 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "home-assistant-libs";
>      repo = "aioslimproto";
> -    tag = version;
> -    hash = "sha256-mbzc3Td9XkxDrtPeIbrZdxn8YLV6yjQ+KXgaRC1GdFc=";
> +    tag = "v${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
https://github.com/NixOS/nixpkgs/pull/506485
