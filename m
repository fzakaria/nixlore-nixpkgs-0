From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamr: init at 1.1
Date: Sat, 05 Sep 2026 08:11:57 +0000
Message-ID: <557028.rc3939966675@nixpkgs.nixlore.dev>
In-Reply-To: <557028.patch.6ee6b5ad7531@nixpkgs.nixlore.dev>
References: <557028@nixpkgs.nixlore.dev> <557028.patch.6ee6b5ad7531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557028#discussion_r3939966675
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamr/package.nix b/pkgs/by-name/ha/hamr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Static URL compressor and QR code optimizer";
> +    homepage = "https://github.com/p2r3/ha.mr";
> +    mainProgram = "hamr";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.libewa ];

You also need to add yourself to `maintainers/maintainer-list.nix`
