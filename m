From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthbuild: init at 0.8.17
Date: Wed, 17 Jun 2026 20:17:15 +0000
Message-ID: <529806.rc3431174679@nixpkgs.nixlore.dev>
In-Reply-To: <529806.patch.1af6bf4a4f90@nixpkgs.nixlore.dev>
References: <529806@nixpkgs.nixlore.dev> <529806.patch.1af6bf4a4f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529806#discussion_r3431174679
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earthbuild/package.nix b/pkgs/by-name/ea/earthbuild/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  version = "0.8.17";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Earthbuild";
> +    repo = "earthbuild";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
