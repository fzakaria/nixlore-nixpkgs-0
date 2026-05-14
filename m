From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] priviblur: init at 0-unstable-2025-08-27
Date: Thu, 14 May 2026 18:49:26 +0000
Message-ID: <519189.rc3243552059@nixpkgs.nixlore.dev>
In-Reply-To: <519189.patch.e4b14373c5b7@nixpkgs.nixlore.dev>
References: <519189@nixpkgs.nixlore.dev> <519189.patch.e4b14373c5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519189#discussion_r3243552059
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/priviblur/package.nix b/pkgs/by-name/pr/priviblur/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "priviblur";
> +  version = "0-unstable-2025-08-27";
> +
> +  src = fetchFromGitHub {
> +    owner = "syeopite";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "priviblur";
```
All `finalAttrs.pname` should be changed to their hardcoded value
