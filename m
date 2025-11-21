From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-rtorrent: drop
Date: Fri, 21 Nov 2025 21:47:03 +0000
Message-ID: <463566.rc2551044870@nixpkgs.nixlore.dev>
In-Reply-To: <463566.patch.7b82f7c2f99a@nixpkgs.nixlore.dev>
References: <463566@nixpkgs.nixlore.dev> <463566.patch.7b82f7c2f99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463566#discussion_r2551044870
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -748,6 +748,7 @@ mapAliases {
>    jdk23_headless = throw "OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-04
>    jdk24 = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
>    jdk24_headless = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
> +  jesec-rtorrent = throw "'jesec-rtorrent' has been removed due to lack of maintainance upstream."; # Added 2025-11-20

```suggestion
  jesec-rtorrent = throw "'jesec-rtorrent' has been removed due to lack of maintenance upstream."; # Added 2025-11-20
```
