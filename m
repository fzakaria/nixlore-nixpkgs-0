From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-changes: 0.0.78 -> 0.2.6
Date: Tue, 09 Jun 2026 16:52:59 +0000
Message-ID: <520193.rc3382395977@nixpkgs.nixlore.dev>
In-Reply-To: <520193.patch.f5862a51fbd0@nixpkgs.nixlore.dev>
References: <520193@nixpkgs.nixlore.dev> <520193.patch.f5862a51fbd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520193#discussion_r3382395977
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-changes/package.nix b/pkgs/by-name/op/openapi-changes/package.nix
> @@ -9,27 +9,50 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pb33f";
>      repo = "openapi-changes";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-Ct4VyYFqdMmROg9SE/pFNOJozSkQtKpgktJVgvtW/HA=";
> +    hash = "sha256-zPDZFJuru67rw4xFSa4tMucmHiin27a112wdCpIpjiQ=";
>    };

```suggestion
    leaveDotGit = true;
  };
```

would `leaveDotGit = true;` (and re-computing the `hash`) remove the need for `git init`/etc in the check phase?
