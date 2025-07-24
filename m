From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shapr3d: init at 5.910.0.9193
Date: Thu, 24 Jul 2025 10:59:31 +0000
Message-ID: <427948.rc2228187985@nixpkgs.nixlore.dev>
In-Reply-To: <427948@nixpkgs.nixlore.dev>
References: <427948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427948#discussion_r2228187985
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11845,6 +11845,8 @@ with pkgs;
>  
>    blender-hip = blender.override { hipSupport = true; };
>  
> +  shapr3d = callPackage ../by-name/sh/shapr3d/package.nix { };

```suggestion
```
`by-name` already populates top level, no need to specify it there
