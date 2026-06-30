From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite_modern_cpp: init at 3.2-unstable-2023-12-03
Date: Tue, 30 Jun 2026 13:21:36 +0000
Message-ID: <537032.rc3499032698@nixpkgs.nixlore.dev>
In-Reply-To: <537032.patch.0b5b80956ab8@nixpkgs.nixlore.dev>
References: <537032@nixpkgs.nixlore.dev> <537032.patch.0b5b80956ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537032#discussion_r3499032698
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

Although it doesn't mean much for `unstable`-version, upstream write change log in `https://github.com/SqliteModernCpp/sqlite_modern_cpp/releases/tag/v${finalAttrs.verison}`

https://github.com/SqliteModernCpp/sqlite_modern_cpp/releases/tag/v3.2
