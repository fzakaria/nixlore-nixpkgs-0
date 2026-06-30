From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite_modern_cpp: init at 3.2-unstable-2023-12-03
Date: Tue, 30 Jun 2026 15:01:56 +0000
Message-ID: <537032.rc3499751353@nixpkgs.nixlore.dev>
In-Reply-To: <537032.rc3499032698@nixpkgs.nixlore.dev>
References: <537032@nixpkgs.nixlore.dev> <537032.rc3499032698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537032#discussion_r3499751353
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite-modern-cpp/package.nix b/pkgs/by-name/sq/sqlite-modern-cpp/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    cp -r $src/hdr/. $out/include/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Lightweight C++ wrapper around sqlite3 C api";
> +    homepage = "https://github.com/SqliteModernCpp/sqlite_modern_cpp";

I was worried about that, but some packages still do

- https://github.com/NixOS/nixpkgs/blob/7efd7ca3ea140e41069b0289c131eb0a2807fb51/pkgs/by-name/pq/pq-cli/package.nix#L42
- https://github.com/NixOS/nixpkgs/blob/10b3b48b25f0e71e900acfce5892014029bc6bfb/pkgs/by-name/ca/cai/package.nix#L126
