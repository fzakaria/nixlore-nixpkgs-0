From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Wed, 02 Sep 2026 01:30:55 +0000
Message-ID: <544604.rc3909936795@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.5b5da0808462@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.5b5da0808462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r3909936795
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hindsight-api/default.nix b/pkgs/development/python-modules/hindsight-api/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  fetchFromGitHub,
> +  runCommand,
> +  setuptools,
> +  hindsight-api-slim,
> +}:
> +
> +let
> +  self = buildPythonPackage (finalAttrs: {

```suggestion
buildPythonPackage (finalAttrs: {
```
Drop the self pattern here. There's no need for it.
