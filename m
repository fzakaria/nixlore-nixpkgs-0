From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grooveauthor: init at 1.1.3
Date: Mon, 22 Sep 2025 14:58:26 +0000
Message-ID: <443511.rc2368863748@nixpkgs.nixlore.dev>
In-Reply-To: <443511.rc2353196702@nixpkgs.nixlore.dev>
References: <443511@nixpkgs.nixlore.dev> <443511.rc2353196702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443511#discussion_r2368863748
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grooveauthor-bin/package.nix b/pkgs/by-name/gr/grooveauthor-bin/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  version = "1.1.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/PerryAsleep/GrooveAuthor/releases/download/v${finalAttrs.version}/GrooveAuthor-v${finalAttrs.version}-linux-x64.tar.gz";
> +    hash = "sha256-IZYtCdjVky80qBVNxicz6IiiEm/JQR72aXpJDWHuRkE=";
> +  };
> +
> +  sourceRoot = ".";

Oh, I wrote the wrong thing. fetchTarball isn't allowed in Nixpkgs. I was thinking of `fetchzip`. But tbh it doesn't really matter cause they unpack the same.
