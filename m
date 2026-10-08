From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: 3.2.4 -> 3.3.1
Date: Thu, 08 Oct 2026 05:32:37 +0000
Message-ID: <571272.rc4215187102@nixpkgs.nixlore.dev>
In-Reply-To: <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev> <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272#discussion_r4215187102
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/immich-models.nix b/pkgs/by-name/im/immich-machine-learning/immich-models.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "immich-app";
> +    repo = "ml-models";
> +    rev = "8bf3fd1b44b0c8608f52fb6e50ddff52826576d8";
> +    hash = "sha256-HkgA6o3AM7evoMn86y+v/eGmQaPiE1nvnxWWgGIg4YQ=";
> +  };
> +
> +  pyproject = true;

We usually put this below `version`.
