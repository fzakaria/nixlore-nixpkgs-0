From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: init at 0.13.0
Date: Sun, 18 Jan 2026 23:02:13 +0000
Message-ID: <481313.rc2702797791@nixpkgs.nixlore.dev>
In-Reply-To: <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
References: <481313@nixpkgs.nixlore.dev> <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481313#discussion_r2702797791
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postInstall = ''
> +    installShellCompletion --cmd ttl \
> +      --bash <($out/bin/ttl --completions bash) \
> +      --fish <($out/bin/ttl --completions fish) \
> +      --zsh <($out/bin/ttl --completions zsh)
> +  '';
> +

add a versionCheckHook + nix-update-script
