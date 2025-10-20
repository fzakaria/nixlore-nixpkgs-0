From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karing: init at 1.2.5.880
Date: Mon, 20 Oct 2025 21:16:01 +0000
Message-ID: <453818.rc2446143214@nixpkgs.nixlore.dev>
In-Reply-To: <453818.rc2445104345@nixpkgs.nixlore.dev>
References: <453818@nixpkgs.nixlore.dev> <453818.rc2445104345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453818#discussion_r2446143214
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karing/package.nix b/pkgs/by-name/ka/karing/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    homepage = "https://github.com/KaringX/karing";
> +    license = with lib.licenses; [
> +      gpl3Plus
> +      unfree
> +    ];
> +    mainProgram = "karing";
> +    maintainers = with lib.maintainers; [ qzylinra ];
> +    platforms = [ "x86_64-linux" ];

I don't understand macOS and I'm not interested
