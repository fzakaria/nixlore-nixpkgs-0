From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:43:14 +0000
Message-ID: <463237.rc2543163768@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543163768
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "projtlauncher-unwrapped";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Project-Tick";
> +    repo = "ProjT-Launcher";
> +    rev = finalAttrs.version; # version 0.0.1 commit hash

```suggestion
    tag = finalAttrs.version;
```
