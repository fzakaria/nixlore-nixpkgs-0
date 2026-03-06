From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Fri, 06 Mar 2026 10:33:52 +0000
Message-ID: <461756.rc2895042297@nixpkgs.nixlore.dev>
In-Reply-To: <461756.rc2809018846@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.rc2809018846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2895042297
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1388,6 +1388,18 @@ mapAliases {
> [...]
> +  nim-unwrapped-2 = throw "'nim-unwrapped-2' has been upgraded and removed, please use 'nim-unwrapped'"; # Added 2025-27-12
> +  nim-unwrapped-2_0 = throw "'nim-unwrapped-2_0' has been upgraded and removed, please use 'nim-unwrapped'"; # Added 2025-27-12
> +  nim-unwrapped-2_2 = throw "'nim-unwrapped-2_2' has been upgraded and removed, please use 'nim-unwrapped'"; # Added 2025-27-12
> +  nim-unwrapped_1_0 = throw "'nim-unwrapped_1_0' has reached EOL, please use 'nim-unwrapped'"; # Added 2025-11-12
> +  nim_1_0 = throw "'nim_1_0' has reached EOL, please use 'nim'"; # Added 2025-11-12
> +  nim_2 = throw "'nim_2' has been upgraded and removed, please use 'nim'"; # Added 2025-27-12
> +  nim_2_0 = throw "'nim_2_0' has been upgraded and removed, please use 'nim'"; # Added 2025-27-12
> +  nim_2_2 = throw "'nim_2_2' has been upgraded and removed, please use 'nim'"; # Added 2025-27-12

This is fixed in newer pr: https://github.com/NixOS/nixpkgs/pull/496960
