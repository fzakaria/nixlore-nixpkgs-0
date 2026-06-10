From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silo: init at 2026-06-18T00-00-00Z
Date: Wed, 10 Jun 2026 13:15:14 +0000
Message-ID: <525650.rc3388589795@nixpkgs.nixlore.dev>
In-Reply-To: <525650.rc3383918217@nixpkgs.nixlore.dev>
References: <525650@nixpkgs.nixlore.dev> <525650.rc3383918217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525650#discussion_r3388589795
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
> @@ -0,0 +1,75 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +let
> +  # The web client verifies that the server version is a valid datetime string:
> +  # https://github.com/minio/minio/blob/3a0e7347cad25c60b2e51ff3194588b34d9e424c/browser/app/js/web.js#L51-L53

I just removed the link itself as there is an example of the version format in comments
