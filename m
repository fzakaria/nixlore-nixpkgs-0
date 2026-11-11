From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 20:00:12 +0000
Message-ID: <586342.rc4542666583@nixpkgs.nixlore.dev>
In-Reply-To: <586342.patch.dd4fcdf05b72@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.patch.dd4fcdf05b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542666583
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "pyemf3";
> +  version = "3.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jeremysanders";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "pyemf3";
```
