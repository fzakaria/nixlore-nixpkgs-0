From: "markhakansson" <markhakansson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-bib: init at 0.5.2
Date: Fri, 15 May 2026 09:39:46 +0000
Message-ID: <505562.rc3247267575@nixpkgs.nixlore.dev>
In-Reply-To: <505562.rc3207439401@nixpkgs.nixlore.dev>
References: <505562@nixpkgs.nixlore.dev> <505562.rc3207439401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505562#discussion_r3247267575
X-GitHub-Login: markhakansson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-bib/package.nix b/pkgs/by-name/md/mdbook-bib/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-tXzecypo5lck2o7qHkj0YNyMHneR/2wMnFjNHOQJMgw=";
> +  };

The convention for structuring Rust package, is that roughly what is already documented in `doc/languages-frameworks/rust.section.md`?
