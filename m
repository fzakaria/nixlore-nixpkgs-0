From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcvideocacher: init at 2026.4.4
Date: Sat, 18 Apr 2026 11:22:12 +0000
Message-ID: <503358.rc3105059147@nixpkgs.nixlore.dev>
In-Reply-To: <503358.patch.f419f35cff24@nixpkgs.nixlore.dev>
References: <503358@nixpkgs.nixlore.dev> <503358.patch.f419f35cff24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503358#discussion_r3105059147
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcvideocacher/package.nix b/pkgs/by-name/vr/vrcvideocacher/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cache VRChat videos locally and fix YouTube videos that fail to load";
> +    homepage = "https://github.com/EllyVR/VRCVideoCacher";
> +    license = lib.licenses.unfree;

I think we should open an issue upstream asking about the license. This is not a blocker for merge though.
