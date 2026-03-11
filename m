From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turingdb: init at 1.22
Date: Wed, 11 Mar 2026 13:36:16 +0000
Message-ID: <498707.rc2918420444@nixpkgs.nixlore.dev>
In-Reply-To: <498707.patch.4827df618d29@nixpkgs.nixlore.dev>
References: <498707@nixpkgs.nixlore.dev> <498707.patch.4827df618d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498707#discussion_r2918420444
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minio-cpp/package.nix b/pkgs/by-name/mi/minio-cpp/package.nix
> @@ -0,0 +1,95 @@
> +# The MinIO C++ Client SDK (minio-cpp / miniocpp).
> +# TuringDB uses a fork of this library for its S3 CONNECT/PUSH/PULL commands.

Remove all the top comments, they are not needed, there's a metadata section and it is already enough.
