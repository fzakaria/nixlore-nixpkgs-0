From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: fix CVE-2026-90780 CVE-2026-90779 CVE-2026-90778
Date: Sat, 19 Sep 2026 15:45:59 +0000
Message-ID: <563981.rc4053665483@nixpkgs.nixlore.dev>
In-Reply-To: <563981.patch.9de4576453e7@nixpkgs.nixlore.dev>
References: <563981@nixpkgs.nixlore.dev> <563981.patch.9de4576453e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563981#discussion_r4053665483
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sipp/package.nix b/pkgs/by-name/si/sipp/package.nix
> @@ -20,6 +21,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      name = "CVE-2026-90779.patch";
> +      url = "https://github.com/SIPp/sipp/commit/09916a92de768ab08056a78e4731f9edc3853e1c.patch";
> +      hash = "sha256-MJe6SMT3yNzbep9/eC4ELCqxMKwe/v9ZkB4q/R0dpUg=";
> +    })
> +    (fetchpatch {
> +      name = "CVE-2026-90778.patch";
> +      url = "https://github.com/SIPp/sipp/commit/ddf22d1a54e0396b2e18ebaf4cf5a3fa860e5da4.patch";

Can you please use https://github.com/SIPp/sipp/commit/d913c75c4ac55fe6d2b79c6dc23d8aa36dbc5283 which is the in-tree commit?
