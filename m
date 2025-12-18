From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargotom: init at 2.3.13
Date: Thu, 18 Dec 2025 22:56:04 +0000
Message-ID: <472182.rc2632902969@nixpkgs.nixlore.dev>
In-Reply-To: <472182.patch.2aa62b005f58@nixpkgs.nixlore.dev>
References: <472182@nixpkgs.nixlore.dev> <472182.patch.2aa62b005f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472182#discussion_r2632902969
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargotom/package.nix b/pkgs/by-name/ca/cargotom/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Cargo.toml LSP";
> +    homepage = "https://github.com/frederik-uni/cargotom";
> +    license = lib.licenses.unfree;

i suggest contacting upstream about adding/clarifying licensing info
