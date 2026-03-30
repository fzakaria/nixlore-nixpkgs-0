From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Mon, 30 Mar 2026 02:03:37 +0000
Message-ID: <500971.rc3007176516@nixpkgs.nixlore.dev>
In-Reply-To: <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.patch.7a9bf2776062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r3007176516
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/pyproject.toml b/pkgs/by-name/ni/nix-required-mounts/pyproject.toml
> @@ -18,3 +18,6 @@ nix-required-mounts = "nix_required_mounts:entrypoint"
>  
>  [tool.black]
>  line-length = 79
> +

```suggestion

[tool.setuptools]
py-modules = [ "nix_required_mounts" ]
```

...from 4622914315265427cf25db67d4106cee3c493e02 instead of `src/`. On GitHub the diffview and the blame are already broken.
