From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 19:43:43 +0000
Message-ID: <331833.rc1870184880@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2479740738@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2479740738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1870184880
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-awarpsharp2/package.nix b/pkgs/by-name/va/vapoursynth-awarpsharp2/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "4.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dubhater";
> +    repo = "vapoursynth-awarpsharp2";
> +    rev = "refs/tags/v${lib.versions.major finalAttrs.version}";
> +    hash = "sha256-wB70gj/WJf+/vLteO05dawPPnvr/22FsDWHOYooF35g=";
> +  };

```suggestion
  version = "4";

  src = fetchFromGitHub {
    owner = "dubhater";
    repo = "vapoursynth-awarpsharp2";
    rev = "refs/tags/v${finalAttrs.version}";
    hash = "sha256-wB70gj/WJf+/vLteO05dawPPnvr/22FsDWHOYooF35g=";
  };
```
