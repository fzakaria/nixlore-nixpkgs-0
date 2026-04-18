From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Sat, 18 Apr 2026 19:47:06 +0000
Message-ID: <510806.rc3105727486@nixpkgs.nixlore.dev>
In-Reply-To: <510806.patch.59f4a8c4ac6b@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev> <510806.patch.59f4a8c4ac6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#discussion_r3105727486
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealdb-surrealkv/package.nix b/pkgs/by-name/su/surrealdb-surrealkv/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    "storage-surrealkv"
> +  ];
> +
> +  env = {
> +    PROTOC = "${protobuf}/bin/protoc";
> +    PROTOC_INCLUDE = "${protobuf}/include";
> +
> +    RUSTFLAGS = "--cfg surrealdb_unstable";

Can we add a comment on why this is needed and when this could be removed potentially ?
