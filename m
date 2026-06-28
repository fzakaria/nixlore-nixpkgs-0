From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Sun, 28 Jun 2026 16:07:41 +0000
Message-ID: <442838.rc3488156829@nixpkgs.nixlore.dev>
In-Reply-To: <442838.patch.809e1fe00714@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev> <442838.patch.809e1fe00714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#discussion_r3488156829
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
> @@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
>        ;
>      pnpm = pnpm_10_29_2;

To fix the security issue, it should be safe to do this change for all occurrances of `pnpm_10_29_2` in this package (for more info see https://github.com/NixOS/nixpkgs/issues/535580#issuecomment-4809489104).

```suggestion
    pnpm = pnpm_10;
```

I know it's a draft and you're still working on this, just thought this could save you some debugging and research time.
