From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite_modern_cpp: init at 3.2-unstable-2023-12-03
Date: Tue, 30 Jun 2026 14:09:00 +0000
Message-ID: <537032.rc3499368365@nixpkgs.nixlore.dev>
In-Reply-To: <537032.rc3499016807@nixpkgs.nixlore.dev>
References: <537032@nixpkgs.nixlore.dev> <537032.rc3499016807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537032#discussion_r3499368365
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlite-modern-cpp/package.nix b/pkgs/by-name/sq/sqlite-modern-cpp/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  catch2,
> +  cmake,
> +  sqlite,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sqlite-modern-cpp";
> +  version = "unstable-2023-12-03";

Sorry! I even forgot to put the 0 I thought should go there. Thanks for the pointer.
