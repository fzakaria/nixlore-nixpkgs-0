From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Fri, 24 Apr 2026 07:17:31 +0000
Message-ID: <491337.rc3136074383@nixpkgs.nixlore.dev>
In-Reply-To: <491337.rc3133498214@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev> <491337.rc3133498214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#discussion_r3136074383
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minio/package.nix b/pkgs/by-name/mi/minio/package.nix
> @@ -74,5 +74,8 @@ buildGoModule (finalAttrs: {
>      ];
>      license = lib.licenses.agpl3Plus;
>      mainProgram = "minio";
> +    knownVulnerabilities = [

Done
