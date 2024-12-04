From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 09:31:55 +0000
Message-ID: <331833.rc1869062193@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2477836392@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2477836392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1869062193
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stgpytools/default.nix b/pkgs/development/python-modules/stgpytools/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Setsugennoao";
> +    repo = "stgpytools";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-YxDQmtyJgYDUcvMxQ4KqA4yYLO8N4fzCyayyBnuZjf0=";
> +  };

```suggestion
  version = "1.2.2";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Setsugennoao";
    repo = "stgpytools";
    rev = "1cfcf8b26315db706ad1947b4ab3ef938a857061"; # upstream did not tag release
    hash = "sha256-tJTq4xPxuFAZLzhworjjixFNWDb0FfBKLBLnttFYvH4=";
  };
```
