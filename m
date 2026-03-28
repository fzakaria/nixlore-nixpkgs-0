From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcvideocacher: init at 2026.4.4
Date: Sat, 28 Mar 2026 13:36:04 +0000
Message-ID: <503358.rc3004840015@nixpkgs.nixlore.dev>
In-Reply-To: <503358.rc3004431372@nixpkgs.nixlore.dev>
References: <503358@nixpkgs.nixlore.dev> <503358.rc3004431372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503358#discussion_r3004840015
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcvideocacher/package.nix b/pkgs/by-name/vr/vrcvideocacher/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  meta = {
> +    description = "A tool to cache VRChat videos locally and fix YouTube videos that fail to load";
> +    homepage = "https://github.com/EllyVR/VRCVideoCacher";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ coolGi ];
> +    mainProgram = "VRCVideoCacher";
> +    platforms = [ "x86_64-linux" ];

Seems to only compile on `x86_64-linux` due to several of the app's dependencies.
