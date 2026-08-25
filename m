From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandhole: 0.10.2 -> 0.10.3
Date: Tue, 25 Aug 2026 23:37:16 +0000
Message-ID: <552814.rc3858424735@nixpkgs.nixlore.dev>
In-Reply-To: <552814.patch.f9ef1d4ae61c@nixpkgs.nixlore.dev>
References: <552814@nixpkgs.nixlore.dev> <552814.patch.f9ef1d4ae61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552814#discussion_r3858424735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sandhole/package.nix b/pkgs/by-name/sa/sandhole/package.nix
> @@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      '';
>      homepage = "https://sandhole.com.br";
>      changelog = "https://github.com/EpicEric/sandhole/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/EpicEric/sandhole/releases/tag/${finalAttrs.src.tag}";
```
