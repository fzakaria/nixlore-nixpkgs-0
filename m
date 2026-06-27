From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcad: init at version 0.5.0
Date: Sat, 27 Jun 2026 05:42:16 +0000
Message-ID: <533059.rc3485362032@nixpkgs.nixlore.dev>
In-Reply-To: <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
References: <533059@nixpkgs.nixlore.dev> <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533059#discussion_r3485362032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +  dontUseNinjaBuild = true;
> +  dontUseNinjaInstall = true;
> +  dontUseNinjaCheck = true;
> +
> +  meta = {
> +    description = "a description language for modeling parameterizable geometric objects";

```suggestion
    description = "Description language for modeling parameterizable geometric objects";
```
