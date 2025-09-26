From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Fri, 26 Sep 2025 05:44:33 +0000
Message-ID: <445583.rc2380927930@nixpkgs.nixlore.dev>
In-Reply-To: <445583.patch.dbeffaaba878@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev> <445583.patch.dbeffaaba878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2380927930
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12742,6 +12740,8 @@ with pkgs;
>  
>    rgp = libsForQt5.callPackage ../development/tools/rgp { };
>  
> +  ringboard-wayland = callPackage ../by-name/ri/ringboard.nix { backend = "wayland"; };

Has the name been changed to `displayServer`? https://github.com/NixOS/nixpkgs/pull/445583#discussion_r2377499810

```suggestion
  ringboard-wayland = callPackage ../by-name/ri/ringboard.nix { displayServer = "wayland"; };
```

https://github.com/NixOS/nixpkgs/pull/445583/files#diff-11a1ad0c1ab1361e377ba87d5793622cb6ff32393c0f4a71881f13d0f8403fc2R11
