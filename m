From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-nix-repl: init at 0.5.7
Date: Wed, 01 Jul 2026 13:05:06 +0000
Message-ID: <477175.rc3506124005@nixpkgs.nixlore.dev>
In-Reply-To: <477175.patch.51afa884c418@nixpkgs.nixlore.dev>
References: <477175@nixpkgs.nixlore.dev> <477175.patch.51afa884c418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477175#discussion_r3506124005
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-nix-repl/package.nix b/pkgs/by-name/md/mdbook-nix-repl/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "mdBook preprocessor to provide nix-repl functionality within mdbook";
> +    mainProgram = "mdbook-nix-repl";
> +    homePage = "https://github.com/saylesss88/mdbook-nix-repl";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.saylesss88 ];

You also need to add yourself to `maintainers/maintainer-list.nix` :)
