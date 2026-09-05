From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Sat, 05 Sep 2026 13:26:05 +0000
Message-ID: <557152.rc3940753301@nixpkgs.nixlore.dev>
In-Reply-To: <557152.patch.47bf29275f97@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev> <557152.patch.47bf29275f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152#discussion_r3940753301
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "Fast NixOS package search CLI with clean output";
> +    homepage = "https://github.com/Sh0rtRound-wq/NixEasySearch";
> +    license = lib.licenses.mit;
> +    mainProgram = "nes";
> +    maintainers = [ lib.maintainers.sh0rtround ];
> +  };

Platforms are missing.
