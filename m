From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: 1.1.22 -> 1.1.23
Date: Sun, 07 Jun 2026 21:03:54 +0000
Message-ID: <499670.rc3370083765@nixpkgs.nixlore.dev>
In-Reply-To: <499670.patch.ca218862cbdc@nixpkgs.nixlore.dev>
References: <499670@nixpkgs.nixlore.dev> <499670.patch.ca218862cbdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499670#discussion_r3370083765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmtp/package.nix b/pkgs/by-name/li/libmtp/package.nix
> @@ -15,29 +14,15 @@
> [...]
>    pname = "libmtp";
> -  version = "1.1.22";
> +  version = "1.1.23";
>  
>    src = fetchFromGitHub {
>      owner = "libmtp";
>      repo = "libmtp";
>      rev = "libmtp-${builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";

```suggestion
    tag = "libmtp-${builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
```
