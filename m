From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remark42: init at 1.15.0
Date: Wed, 04 Feb 2026 23:26:26 +0000
Message-ID: <483661.rc2766396129@nixpkgs.nixlore.dev>
In-Reply-To: <483661.patch.cc7774848774@nixpkgs.nixlore.dev>
References: <483661@nixpkgs.nixlore.dev> <483661.patch.cc7774848774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483661#discussion_r2766396129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  modRoot = backendDir;
> +
> +  # build the main package in ./backend/app
> +  subPackages = [ "app" ];
> +
> +  # Embed the prebuilt web UI into the backend, producing a self-contained executable.
> +  # Upstream also describes producing a single binary "with everything embedded".
> +  # See: https://remark42.com/docs/getting-started/installation/

```suggestion
```
This probably just uses go embed, so we do not embed anything here but just copy things into place at which the comment just repeats the code, so we can omit it.
