From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] sqlite3: apply patch for CVE-2025-6965
Date: Mon, 28 Jul 2025 08:33:35 +0000
Message-ID: <428301.rc2235325975@nixpkgs.nixlore.dev>
In-Reply-To: <428301.patch.9b2e67077eb3@nixpkgs.nixlore.dev>
References: <428301@nixpkgs.nixlore.dev> <428301.patch.9b2e67077eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428301#discussion_r2235325975
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -53,6 +54,9 @@ stdenv.mkDerivation rec {
>  
>      # https://sqlite.org/src/info/2025-02-16T10:57z
>      ./CVE-2025-3277_CVE-2025-29087.patch
> +
> +    # https://www.sqlite.org/src/info/5508b56fd24016c13981ec280ecdd833007c9d8dd595edb295b984c2b487b5c8
> +    ./CVE-2025-6965.patch

Why does the patch differ from the posted URL?  In particular, the first `src/sqliteInt.h` hunk seems missing.  (`SMXV`, `UMXV`)
