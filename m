From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-ofi-nccl: 1.21.1 -> 1.22.0
Date: Wed, 11 Nov 2026 09:02:06 +0000
Message-ID: <579809.rc4535910466@nixpkgs.nixlore.dev>
In-Reply-To: <579809.patch.4ed82e826bff@nixpkgs.nixlore.dev>
References: <579809@nixpkgs.nixlore.dev> <579809.patch.4ed82e826bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579809#discussion_r4535910466
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
> @@ -58,14 +49,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "This is a plugin which lets EC2 developers use libfabric as network provider while running NCCL applications";
>      homepage = "https://github.com/aws/aws-ofi-nccl";
>      changelog = "https://github.com/aws/aws-ofi-nccl/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ jlesquembre ];
> -    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +      _81reap

```suggestion
      81reap
```
