From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Thu, 23 Apr 2026 20:06:20 +0000
Message-ID: <491337.rc3133498214@nixpkgs.nixlore.dev>
In-Reply-To: <491337.patch.e9d5e30aaf95@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev> <491337.patch.e9d5e30aaf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#discussion_r3133498214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minio/package.nix b/pkgs/by-name/mi/minio/package.nix
> @@ -74,5 +74,8 @@ buildGoModule (finalAttrs: {
>      ];
>      license = lib.licenses.agpl3Plus;
>      mainProgram = "minio";
> +    knownVulnerabilities = [

Let's list the CVEs from https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-4303217002 explicitly.
