From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-libclc: init at 22.1.8.3, use in mesa
Date: Fri, 07 Aug 2026 19:31:44 +0000
Message-ID: <549754.rc3738285573@nixpkgs.nixlore.dev>
In-Reply-To: <549754.patch.935c23a7e97f@nixpkgs.nixlore.dev>
References: <549754@nixpkgs.nixlore.dev> <549754.patch.935c23a7e97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549754#discussion_r3738285573
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1250,6 +1250,7 @@ mapAliases {
>    libbson = throw "'libbson' has been renamed to/replaced by 'mongoc'"; # Converted to throw 2025-10-27
>    libcef = throw "'libcef' has been removed, as no packages depend on it"; # Added 2025-11-06
>    libchamplain = throw "'libchamplain' has been removed due to reliance on insecure libsoup 2.4. Consider using 'libchamplain_libsoup3' instead"; # Added 2026-05-29
> +  libclc = throw "'libclc' has been removed, as no packages use it; reach out to LLVM/Mesa maintainers if you need this back."; # Added 2026-08-06

👍
