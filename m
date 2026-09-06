From: "Sh0rtRound-wq" <Sh0rtRound-wq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Sun, 06 Sep 2026 02:06:37 +0000
Message-ID: <557152.rc3942676322@nixpkgs.nixlore.dev>
In-Reply-To: <557152.rc3940753301@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev> <557152.rc3940753301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152#discussion_r3942676322
X-GitHub-Login: Sh0rtRound-wq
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

I added this and made sure there was still only 2 commits along with the finalAttrs.version for the final version
