From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scim2-cli: init at 0.2.3
Date: Sun, 15 Nov 2026 18:11:05 +0000
Message-ID: <531479.rc4579559903@nixpkgs.nixlore.dev>
In-Reply-To: <531479.patch.4eb73ea70033@nixpkgs.nixlore.dev>
References: <531479@nixpkgs.nixlore.dev> <531479.patch.4eb73ea70033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531479#discussion_r4579559903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scim2-cli/package.nix b/pkgs/by-name/sc/scim2-cli/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +let
> +  pp = python3Packages;
> +in

```suggestion
```
