From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkkc: drop
Date: Wed, 10 Sep 2025 06:50:02 +0000
Message-ID: <437721.rc2335732420@nixpkgs.nixlore.dev>
In-Reply-To: <437721.patch.84aad828626d@nixpkgs.nixlore.dev>
References: <437721@nixpkgs.nixlore.dev> <437721.patch.84aad828626d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437721#discussion_r2335732420
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1319,6 +1319,8 @@ mapAliases {
>    libiconv-darwin = darwin.libiconv;
>    libixp_hg = libixp;
>    libjpeg_drop = throw "'libjpeg_drop' has been renamed to/replaced by 'libjpeg_original'"; # Converted to throw 2024-10-17
> +  libkkc = throw "'libkkc' has been removed due to lack of maintenance. Consider using anthy instead"; # added 2025-08-28
> +  libkkc-data = throw "'libkkc-data' has been remoed as it was depending on libkkc which was removed"; # Added 2025-08-28

```suggestion
  libkkc-data = throw "'libkkc-data' has been removed as it was depending on libkkc which was removed"; # Added 2025-08-28
```
