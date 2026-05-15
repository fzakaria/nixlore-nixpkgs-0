From: "markhakansson" <markhakansson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-bib: init at 0.5.2
Date: Fri, 15 May 2026 09:33:10 +0000
Message-ID: <505562.rc3247235666@nixpkgs.nixlore.dev>
In-Reply-To: <505562.rc3207437363@nixpkgs.nixlore.dev>
References: <505562@nixpkgs.nixlore.dev> <505562.rc3207437363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505562#discussion_r3247235666
X-GitHub-Login: markhakansson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-bib/package.nix b/pkgs/by-name/md/mdbook-bib/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rustPlatform,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "mdbook-bib";
> +  version = "0.5.2";

Cool, I've not seen `__structuredAttrs` before, granted I have not written *that* many packages. Is this a sane default for most new Rust packages?
