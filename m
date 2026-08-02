From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agevault: init at 1.1.2
Date: Sun, 02 Aug 2026 23:32:57 +0000
Message-ID: <548613.rc3700597432@nixpkgs.nixlore.dev>
In-Reply-To: <548613.patch.24802ae71a11@nixpkgs.nixlore.dev>
References: <548613@nixpkgs.nixlore.dev> <548613.patch.24802ae71a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548613#discussion_r3700597432
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ndavd";
> +    repo = "agevault";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Uc4g1dBGIIXciTbZRi7ADfQGiGNe0447kZ+unY1L+w8=";
> +  };
> +

```suggestion

  __structuredAttrs = true;

```
