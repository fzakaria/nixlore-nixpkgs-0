From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.17.0
Date: Mon, 08 Jun 2026 21:43:38 +0000
Message-ID: <529669.rc3376534874@nixpkgs.nixlore.dev>
In-Reply-To: <529669.patch.e08ddef2cb8a@nixpkgs.nixlore.dev>
References: <529669@nixpkgs.nixlore.dev> <529669.patch.e08ddef2cb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529669#discussion_r3376534874
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  subPackages = "cmd/bindery";
> +
> +  npmDeps = fetchNpmDeps {
> +    src = "${finalAttrs.src}/web";
> +    hash = "sha256-EHgKGEbiZ6Yousddczmsn9cAhBM8tLq2VgmqAL5y15M=";
> +  };
> +
> +  npmRoot = "web";

Isn't this already set above? Does it even build with this set?
