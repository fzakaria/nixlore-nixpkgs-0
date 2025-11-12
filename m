From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: remove nim1 EOL
Date: Wed, 12 Nov 2025 14:48:22 +0000
Message-ID: <460946.rc2518609780@nixpkgs.nixlore.dev>
In-Reply-To: <460946.patch.dfbe568454e9@nixpkgs.nixlore.dev>
References: <460946@nixpkgs.nixlore.dev> <460946.patch.dfbe568454e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460946#discussion_r2518609780
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1110,6 +1110,11 @@ mapAliases {
>    "; # Added 2025-09-25
>    nextcloud30Packages = throw "Nextcloud 30 is EOL!"; # Added 2025-09-25
>    nfstrace = throw "nfstrace has been removed, as it was broken"; # Added 2025-08-25
> +  nim_1_0 = throw "'nim_1_0' has reached EOL, please use 'nim'"; # Added 2025-11-12
> +  nim-1_0 = throw "'nim-1_0' has reached EOL, please use 'nim'"; # Added 2025-11-12
> +  nim1 = throw "'nim1' has reached EOL, please use 'nim'"; # Added 2025-11-12
> +  nim-unwrapped_1_0 = throw "'nim-unwrapped_1_0' has reached EOL, please use 'nim-wrapped'"; # Added 2025-11-12
> +  nim-unwrapped-1 = throw "'nim-unwrapped-1' has reached EOL, please use 'nim-wrapped'"; # Added 2025-11-12

```suggestion
  nim-unwrapped_1_0 = throw "'nim-unwrapped_1_0' has reached EOL, please use 'nim-unwrapped'"; # Added 2025-11-12
  nim-unwrapped-1 = throw "'nim-unwrapped-1' has reached EOL, please use 'nim-unwrapped'"; # Added 2025-11-12
```
