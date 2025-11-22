From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Sat, 22 Nov 2025 19:32:45 +0000
Message-ID: <463237.rc2553318418@nixpkgs.nixlore.dev>
In-Reply-To: <463237.r3496918951@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.r3496918951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2553318418
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    hash = "sha256-yy0q+bky80LtK1GWzz7qpM+aAGrOqLuewbid8WT1ilk=";
> +  };
> +in
> +assert lib.assertMsg (
> +  gamemodeSupport -> stdenv.hostPlatform.isLinux
> +) "gamemodeSupport is only available on Linux.";
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "projtlauncher-unwrapped";

```suggestion
  pname = "projtlauncher";
```

No need to have unwrapped in the name.
