From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 14:07:01 +0000
Message-ID: <487045.rc2777592343@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2766015940@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2766015940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777592343
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-32.nix b/pkgs/by-name/mi/millennium/millennium-32.nix
> @@ -0,0 +1,142 @@
> [...]
> +  fetchFromGitHub,
> +
> +  sourcesJson ? ./sources.json,
> +  inputs ? builtins.mapAttrs (name: info: fetchFromGitHub info) (lib.importJSON sourcesJson),
> +
> +  millennium-shims ? callPackage ./shims.nix { inherit (inputs) millennium-src; },
> +  millennium-frontend ? callPackage ./frontend.nix { inherit (inputs) millennium-src; },
> +  millennium-python ? callPackage ./python.nix { },

implemented
