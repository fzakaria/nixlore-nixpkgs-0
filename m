From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stuntrally: 2.7 -> 3.3
Date: Sat, 17 Jan 2026 07:42:59 +0000
Message-ID: <480568.rc2700731606@nixpkgs.nixlore.dev>
In-Reply-To: <480568.patch.e67ebfeebdd6@nixpkgs.nixlore.dev>
References: <480568@nixpkgs.nixlore.dev> <480568.patch.e67ebfeebdd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480568#discussion_r2700731606
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mygui-next/package.nix b/pkgs/by-name/my/mygui-next/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString withOgre "-I${ogre}/include/OGRE -I${ogre}/include/OGRE/Hlms/Common -I${ogre}/include/OGRE/Hlms/Unlit -I${ogre}/include/OGRE/Hlms/Pbs";
> +
> +  meta = {
> +    homepage = "http://mygui.info/";
> +    changelog = "https://github.com/MyGUI/mygui/releases/tag/MyGUI${finalAttrs.version}";
> +    description = "Library for creating GUIs for games and 3D applications";
> +    maintainers = with lib.maintainers; [ sigmasquadron ];

When basing your recipes on the existing ones, remember to remove the maintainers since they are not necessarily interested in maintaining forks.
