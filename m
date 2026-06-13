From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmytoes: init at 0.5.1
Date: Sat, 13 Jun 2026 06:12:13 +0000
Message-ID: <531241.rc3407527874@nixpkgs.nixlore.dev>
In-Reply-To: <531241.patch.0aa54ed1134b@nixpkgs.nixlore.dev>
References: <531241@nixpkgs.nixlore.dev> <531241.patch.0aa54ed1134b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531241#discussion_r3407527874
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/allmytoes/package.nix b/pkgs/by-name/al/allmytoes/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  nix-update-script,
> +  rustPlatform,
> +  fetchFromGitLab,
> +  ...

This is a bit of a nit, but ellipsis aren't required here since `callPackage` provides all necessary inputs

```suggestion
```
