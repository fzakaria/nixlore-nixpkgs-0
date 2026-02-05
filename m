From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Thu, 05 Feb 2026 14:23:02 +0000
Message-ID: <467150.rc2769440271@nixpkgs.nixlore.dev>
In-Reply-To: <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2769440271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typ2docx/package.nix b/pkgs/by-name/ty/typ2docx/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sghng";
> +    repo = "typ2docx";
> +    tag = "v${version}";
> +    hash = "sha256-8Jb13qiS+dpyfJS4m2T6STzORs1VzRKwC8GGgEwiVtU=";
> +  };
> +
> +  # use `v${version}` for update script

```suggestion
```
