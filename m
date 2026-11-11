From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] send: 3.4.27 -> 3.5.0
Date: Wed, 11 Nov 2026 16:53:11 +0000
Message-ID: <582123.rc4540744547@nixpkgs.nixlore.dev>
In-Reply-To: <582123.patch.a65793c32f50@nixpkgs.nixlore.dev>
References: <582123@nixpkgs.nixlore.dev> <582123.patch.a65793c32f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582123#discussion_r4540744547
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/send/package.nix b/pkgs/by-name/se/send/package.nix
> @@ -45,22 +52,48 @@ buildNpmPackage (finalAttrs: {
> [...]
>      };
>    };
> 
>    meta = {
>      description = "File Sharing Experiment";
> -    changelog = "https://github.com/timvisee/send/releases/tag/v${finalAttrs.version}";
> -    homepage = "https://github.com/timvisee/send";
> +    changelog = "https://gitlab.com/timvisee/send/-/tags/v${finalAttrs.version}";

This does not display a changelog.

```suggestion
```
