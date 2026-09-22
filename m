From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] gz-sim: init Gazebo robotics simulator ecosystem
Date: Tue, 22 Sep 2026 11:25:06 +0000
Message-ID: <505237.rc4071059486@nixpkgs.nixlore.dev>
In-Reply-To: <505237.patch.b26b6db1c1f2@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev> <505237.patch.b26b6db1c1f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237#discussion_r4071059486
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next-2/package.nix b/pkgs/by-name/og/ogre-next-2/package.nix
> @@ -0,0 +1,214 @@
> [...]
> +          "OGRE-Overlay"
> +        ];
> +    versionCheck = true;
> +  };
> +
> +  meta = {
> +    description = "3D Object-Oriented Graphics Rendering Engine (2.x series)";
> +    homepage = "https://www.ogre3d.org/";

```suggestion
    downloadPage = "https://github.com/OGRECave/ogre-next";
    homepage = "https://www.ogre3d.org/";
```
