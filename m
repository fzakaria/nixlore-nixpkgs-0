From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_8: drop
Date: Wed, 08 Jul 2026 15:18:24 +0000
Message-ID: <539222.rc3545169430@nixpkgs.nixlore.dev>
In-Reply-To: <539222.patch.5f7a35a9b36b@nixpkgs.nixlore.dev>
References: <539222@nixpkgs.nixlore.dev> <539222.patch.5f7a35a9b36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539222#discussion_r3545169430
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
> @@ -26,34 +27,49 @@ let
> [...]
> +      inherit (finalAttrs)
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        postPatch
> +        ;
> +      pnpm = pnpm_9;

```suggestion
      inherit pnpm;
```
