From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: 3.2.4 -> 3.3.1
Date: Wed, 07 Oct 2026 19:52:47 +0000
Message-ID: <571272.rc4211308398@nixpkgs.nixlore.dev>
In-Reply-To: <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev> <571272.patch.032dcde4fa54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272#discussion_r4211308398
X-GitHub-Login: diogotcorreia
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

Hey @mertalev, sorry for pinging you

Do you know if there are plans to either make tagged releases of `immich-models` or eventually move it into the immich-app/immich repo?

It would help us avoid accidentally shipping an outdated version of `immich-models` in the future

Thanks!
