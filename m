From: "mertalev" <mertalev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: 3.2.4 -> 3.3.1
Date: Wed, 07 Oct 2026 20:40:07 +0000
Message-ID: <571272.rc4211744066@nixpkgs.nixlore.dev>
In-Reply-To: <571272.rc4211308398@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev> <571272.rc4211308398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272#discussion_r4211744066
X-GitHub-Login: mertalev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/immich-models.nix b/pkgs/by-name/im/immich-machine-learning/immich-models.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "immich-models";
> +  version = "0-unstable-2026-10-06";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "immich-app";
> +    repo = "ml-models";
> +    rev = "8bf3fd1b44b0c8608f52fb6e50ddff52826576d8";

Oh, sorry for the trouble! We don't have a package index or publish to one, so it's used as a Git dependency. We can do tagged releases and specify the tag instead if that helps.
