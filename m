From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsdisplay: init at 0.2.5; lsgpus: init at 0.2.6
Date: Sat, 22 Aug 2026 18:24:39 +0000
Message-ID: <555371.rc3836707830@nixpkgs.nixlore.dev>
In-Reply-To: <555371.patch.5ffdc3add563@nixpkgs.nixlore.dev>
References: <555371@nixpkgs.nixlore.dev> <555371.patch.5ffdc3add563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555371#discussion_r3836707830
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsdisplay/package.nix b/pkgs/by-name/ls/lsdisplay/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "lsdisplay";
> +  version = "0.2.5";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
    inherit (finalAttrs) pname version;
```
