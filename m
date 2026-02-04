From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remark42: init at 1.15.0
Date: Wed, 04 Feb 2026 23:26:55 +0000
Message-ID: <483661.rc2766397099@nixpkgs.nixlore.dev>
In-Reply-To: <483661.patch.cc7774848774@nixpkgs.nixlore.dev>
References: <483661@nixpkgs.nixlore.dev> <483661.patch.cc7774848774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483661#discussion_r2766397099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  backendDir = "backend";
> +  frontendDir = "frontend";
> +
> +  # the Remark42 UI build we want to produce is the workspace app at
> +  # frontend/apps/remark42, and its output is at frontend/apps/remark42/public
> +  frontendApp = "./apps/remark42";
> +  frontendPublicDir = "apps/remark42/public";
> +

```suggestion
```
