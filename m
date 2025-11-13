From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Thu, 13 Nov 2025 19:58:39 +0000
Message-ID: <455683.rc2524762463@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc2523176181@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc2523176181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2524762463
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/package.nix b/pkgs/by-name/cu/cubyz/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  # Symlink the assets to $out, add a desktop entry
> +  postBuild = ''
> +    mkdir -p $out/assets/cubyz
> +    ln -s $assets/* $out/assets/cubyz/
> +    ln -s $src/assets/cubyz/* $out/assets/cubyz/
> +
> +    mkdir -p $out/share/applications

I have looked into it, this seems to be just straight up worse than what im doing now
It is not any easier to understand or write, it does not allow to specify proper filepaths to binary/logo, it gives roughly the same result
Is there any specific reason to use that?
