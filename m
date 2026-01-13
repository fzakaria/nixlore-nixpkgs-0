From: "ahmetfurkankavraz" <ahmetfurkankavraz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: apply patches for CVE-2025-15279, CVE-2025-15275 and CVE-2025-15269
Date: Tue, 13 Jan 2026 08:23:53 +0000
Message-ID: <478695.rc2685363648@nixpkgs.nixlore.dev>
In-Reply-To: <478695.patch.7a8c7944a666@nixpkgs.nixlore.dev>
References: <478695@nixpkgs.nixlore.dev> <478695.patch.7a8c7944a666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478695#discussion_r2685363648
X-GitHub-Login: ahmetfurkankavraz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
> @@ -48,6 +49,21 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      # Provide a Nix-controlled location for the initial `sys.path` entry.
>      (replaceVars ./set-python-sys-path.patch { python = "${py}/${py.sitePackages}"; })
> +    (fetchpatch {
> +      name = "CVE-2025-15279.patch";

Feel free to apply this commit as well 
https://github.com/fontforge/fontforge/commit/720ea95020c964202928afd2e93b0f5fac11027e
