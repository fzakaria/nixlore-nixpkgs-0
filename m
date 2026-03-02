From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedoom: init at 0.13.0
Date: Mon, 02 Mar 2026 23:27:42 +0000
Message-ID: <494611.rc2875220705@nixpkgs.nixlore.dev>
In-Reply-To: <494611.rc2874637772@nixpkgs.nixlore.dev>
References: <494611@nixpkgs.nixlore.dev> <494611.rc2874637772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494611#discussion_r2875220705
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedoom/package.nix b/pkgs/by-name/fr/freedoom/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    hash = "sha256-uOLyh/epVxv3/N+6P1glBX1ZkGWzHWGaERYZRSL/3AU=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    asciidoc
> +    asciidoctor

It's required to generate the PDF documentation.
