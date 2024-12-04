From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 19:41:37 +0000
Message-ID: <331833.rc1870181911@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2479740738@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2479740738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1870181911
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rg/rgsf/package.nix b/pkgs/by-name/rg/rgsf/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "5.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "IFeelBloated";
> +    repo = "RGSF";
> +    rev = "refs/tags/r${lib.versions.major finalAttrs.version}";
> +    hash = "sha256-/w4z8cv4cl+6e8n+fA9axIRVuDo6gFahxM4Rghkpbv0=";
> +  };

```suggestion
  version = "5";

  src = fetchFromGitHub {
    owner = "IFeelBloated";
    repo = "RGSF";
    rev = "refs/tags/r${finalAttrs.version}";
    hash = "sha256-/w4z8cv4cl+6e8n+fA9axIRVuDo6gFahxM4Rghkpbv0=";
  };
```
