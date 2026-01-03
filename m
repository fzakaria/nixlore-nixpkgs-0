From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sc2-smurf-detector: add package
Date: Sat, 03 Jan 2026 02:25:44 +0000
Message-ID: <475627.rc2658655904@nixpkgs.nixlore.dev>
In-Reply-To: <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
References: <475627@nixpkgs.nixlore.dev> <475627.patch.5c7cde91a747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475627#discussion_r2658655904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sc2-smurf-detector/package.nix b/pkgs/by-name/sc/sc2-smurf-detector/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "sc2-smurf-detector";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitea {
> +    domain = "git.kittycloud.eu";
> +    owner = "mizule";
> +    repo = "sc2-smurf-detector";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
