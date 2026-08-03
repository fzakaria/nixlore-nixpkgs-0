From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clin: init at 0.9.9
Date: Mon, 03 Aug 2026 01:59:51 +0000
Message-ID: <546410.rc3700921581@nixpkgs.nixlore.dev>
In-Reply-To: <546410.rc3700919539@nixpkgs.nixlore.dev>
References: <546410@nixpkgs.nixlore.dev> <546410.rc3700919539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546410#discussion_r3700921581
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clin/package.nix b/pkgs/by-name/cl/clin/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "clin";
> +  version = "0.9.9";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "reekta92";
> +    repo = "clin-rs";
> +    tag = finalAttrs.version;

The GitHub repo uses tags prefixed with `v`
