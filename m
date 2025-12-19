From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gridix: init at 3.0.0
Date: Fri, 19 Dec 2025 21:27:09 +0000
Message-ID: <472483.rc2636350284@nixpkgs.nixlore.dev>
In-Reply-To: <472483.patch.3551e47e3b3c@nixpkgs.nixlore.dev>
References: <472483@nixpkgs.nixlore.dev> <472483.patch.3551e47e3b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472483#discussion_r2636350284
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      PostgreSQL, and MySQL. Features include SSH tunneling, SSL/TLS encryption,
> +      AES-256-GCM encrypted password storage, 19 built-in themes, and Helix/Vim-style
> +      keybindings for efficient navigation and editing.
> +    '';
> +    homepage = "https://github.com/MCB-SMART-BOY/Gridix";
> +    changelog = "https://github.com/MCB-SMART-BOY/Gridix/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

add yourself as a maintainer or find a willing adopter, please

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#maintainers-var-meta-maintainers
