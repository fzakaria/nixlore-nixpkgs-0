From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 09:29:53 +0000
Message-ID: <331833.rc1869057953@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2477836392@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2477836392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1869057953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vstools/default.nix b/pkgs/development/python-modules/vstools/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Jaded-Encoding-Thaumaturgy";
> +    repo = "vs-tools";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-XqPIh2iTxcIU3o8XIrsE1o4B8D/YkP7nlJB40woG+so=";
> +  };

```suggestion
  version = "3.3.3";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Jaded-Encoding-Thaumaturgy";
    repo = "vs-tools";
    rev = "refs/tags/v${version}";
    hash = "sha256-YqRUBGCJcEXeYzlHq4zSEpVAXZhuxV9xA1Exfs6RLAI=";
  };
```
