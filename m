From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide changelogs fixes
Date: Tue, 28 Apr 2026 14:54:25 +0000
Message-ID: <514355.rc3155083488@nixpkgs.nixlore.dev>
In-Reply-To: <514355.patch.baa2722e3c79@nixpkgs.nixlore.dev>
References: <514355@nixpkgs.nixlore.dev> <514355.patch.baa2722e3c79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514355#discussion_r3155083488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castget/package.nix b/pkgs/by-name/ca/castget/package.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
>        primarily intended for automatic, unattended downloading of podcasts.
>      '';
>      homepage = "https://castget.johndal.com/";
> -    changelog = "https://github.com/mlj/castget/blob/${finalAttrs.version}/CHANGES.md";
> +    changelog = "https://github.com/mlj/castget/blob/master/CHANGES.md";

```suggestion
    changelog = "https://github.com/mlj/castget/blob/${src.rev}/CHANGES.md";
```
maybe?
