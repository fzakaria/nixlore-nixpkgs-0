From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aube: 1.9.1 -> 1.26.0
Date: Sun, 12 Jul 2026 17:22:46 +0000
Message-ID: <539678.rc3566761586@nixpkgs.nixlore.dev>
In-Reply-To: <539678.patch.b92228378d23@nixpkgs.nixlore.dev>
References: <539678@nixpkgs.nixlore.dev> <539678.patch.b92228378d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539678#discussion_r3566761586
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aube/package.nix b/pkgs/by-name/au/aube/package.nix
> @@ -29,8 +30,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      rm -f $out/bin/generate-settings-docs

```suggestion
    rm -f $out/bin/generate-{settings,error-codes}-docs
```
