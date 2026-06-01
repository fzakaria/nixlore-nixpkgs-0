From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Mon, 01 Jun 2026 11:03:03 +0000
Message-ID: <521460.rc3333600207@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc3268831428@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc3268831428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r3333600207
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchurl,
> +  pname ? "greenlight",
> +  version ? "2.4.1",
> +  src-appimage ? fetchurl {
> +    url = "https://github.com/unknownskl/greenlight/releases/download/v${version}/Greenlight-${version}.AppImage";
> +    hash = "sha256-CYf0BCkQB4ms9bj9fPgEgdjHA/JvKaCxgC6wb7/bc1c=";
> +  },
> +}:

ignore this comment
