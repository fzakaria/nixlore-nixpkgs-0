From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcad: init at version 0.5.0
Date: Sat, 27 Jun 2026 05:41:57 +0000
Message-ID: <533059.rc3485361617@nixpkgs.nixlore.dev>
In-Reply-To: <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
References: <533059@nixpkgs.nixlore.dev> <533059.patch.394c12f73074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533059#discussion_r3485361617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "microcad";
> +  version = "0.5.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromCodeberg {
> +    owner = "microcad";
> +    repo = "microcad";
> +    tag = "v${finalAttrs.version}"; # Can be a commit hash or a tag

```suggestion
    tag = "v${finalAttrs.version}";
```
