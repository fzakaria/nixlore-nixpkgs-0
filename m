From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Sat, 30 May 2026 20:50:33 +0000
Message-ID: <526033.rc3329303729@nixpkgs.nixlore.dev>
In-Reply-To: <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev> <526033.patch.0338e9e3c71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#discussion_r3329303729
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -3,6 +3,7 @@
>    stdenv,
>    fetchzip,
>    autoPatchelfHook,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
