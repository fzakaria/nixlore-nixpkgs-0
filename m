From: "lpulley" <lpulley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkwebfont: init at 0.2.0-alpha10
Date: Fri, 25 Jul 2025 18:58:39 +0000
Message-ID: <427063.rc2231818762@nixpkgs.nixlore.dev>
In-Reply-To: <427063.rc2218307552@nixpkgs.nixlore.dev>
References: <427063@nixpkgs.nixlore.dev> <427063.rc2218307552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427063#discussion_r2231818762
X-GitHub-Login: lpulley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkwebfont/package.nix b/pkgs/by-name/mk/mkwebfont/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "Lymia";
> +    repo = "mkwebfont";
> +    rev = "v${version}";
> +    hash = "sha256-EN2p8B5bU28p9lRT3uQlwp9DDIskVRvuIFA+M6qPCPY=";
> +    fetchSubmodules = true;
> +  };
> +
> +  useFetchCargoVendor = true;

Sounds good! I copied this from `zola`.
