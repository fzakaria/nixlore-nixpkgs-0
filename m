From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Fri, 31 Oct 2025 21:13:50 +0000
Message-ID: <425872.rc2482692884@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2482692884
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/booklore/package.nix b/pkgs/by-name/bo/booklore/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  fetchFromGitHub,
> +  buildNpmPackage,
> +  gradle_9,
> +  makeWrapper,
> +  openjdk25,
> +}:
> +let
> +  version = "1.5.0";

```suggestion
  version = "1.10.0";
```

Update released very recently: https://github.com/booklore-app/booklore/releases/tag/v1.10.0

I've added the updated hashes as well.
