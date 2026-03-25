From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcvideocacher: init at 2026.4.4
Date: Wed, 25 Mar 2026 13:10:35 +0000
Message-ID: <503358.rc2988122343@nixpkgs.nixlore.dev>
In-Reply-To: <503358.patch.f419f35cff24@nixpkgs.nixlore.dev>
References: <503358@nixpkgs.nixlore.dev> <503358.patch.f419f35cff24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503358#discussion_r2988122343
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcvideocacher/package.nix b/pkgs/by-name/vr/vrcvideocacher/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  executables = [ "VRCVideoCacher" ];
> +  selfContainedBuild = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A tool used to cache VRChat videos to your local disk and/or fix YouTube videos from failing to load.";

```suggestion
    description = "A tool to cache VRChat videos locally and fix YouTube videos that fail to load";
```

A real nitpick that I missed before, sorry.
