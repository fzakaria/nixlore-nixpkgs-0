From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sat, 30 May 2026 14:11:04 +0000
Message-ID: <523462.rc3328852283@nixpkgs.nixlore.dev>
In-Reply-To: <523462.patch.62e65ad348ef@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.patch.62e65ad348ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3328852283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scx-loader/package.nix b/pkgs/by-name/sc/scx-loader/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests = { inherit (nixosTests) scx-loader; };
> +  };
> +
> +  meta = {
> +    mainProgram = "scxctl";
> +    homepage = "https://github.com/sched-ext/scx-loader";
> +    changelog = "https://github.com/sched-ext/scx-loader/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/sched-ext/scx-loader/releases/tag/${finalAttrs.src.tag}";
```
