From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] namespace-cli: 0.0.530 -> 0.0.531
Date: Sat, 04 Jul 2026 06:20:19 +0000
Message-ID: <538122.rc3522694993@nixpkgs.nixlore.dev>
In-Reply-To: <538122.patch.c541602f9c76@nixpkgs.nixlore.dev>
References: <538122@nixpkgs.nixlore.dev> <538122.patch.c541602f9c76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538122#discussion_r3522694993
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namespace-cli/package.nix b/pkgs/by-name/na/namespace-cli/package.nix
> @@ -6,13 +6,13 @@
> [...]
>    pname = "namespace-cli";
> -  version = "0.0.530";
> +  version = "0.0.531";
>  
>    src = fetchFromGitHub {
>      owner = "namespacelabs";
>      repo = "foundation";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
