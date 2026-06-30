From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite_modern_cpp: init at 3.2-unstable-2023-12-03
Date: Tue, 30 Jun 2026 14:54:50 +0000
Message-ID: <537032.rc3499700380@nixpkgs.nixlore.dev>
In-Reply-To: <537032.rc3499032698@nixpkgs.nixlore.dev>
References: <537032@nixpkgs.nixlore.dev> <537032.rc3499032698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537032#discussion_r3499700380
X-GitHub-Login: tetov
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

I added:

```nix
# no changelog for unstable version, change to
# https://github.com/SqliteModernCpp/sqlite_modern_cpp/releases/tag/v${finalAttrs.version}
# if there are new releases in the future
changelog = "https://github.com/SqliteModernCpp/sqlite_modern_cpp/releases";
```
