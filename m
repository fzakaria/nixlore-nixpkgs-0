From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Mon, 21 Jul 2025 03:14:18 +0000
Message-ID: <426432.rc2218108823@nixpkgs.nixlore.dev>
In-Reply-To: <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev> <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#discussion_r2218108823
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  uglify-js,
> +}:
> +
> +let
> +  src = fetchFromGitHub {
> +    owner = "foks-proj";
> +    repo = "go-foks";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
