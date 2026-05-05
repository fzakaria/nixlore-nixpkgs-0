From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Tue, 05 May 2026 13:58:11 +0000
Message-ID: <508784.rc3189001228@nixpkgs.nixlore.dev>
In-Reply-To: <508784.rc3185263579@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev> <508784.rc3185263579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#discussion_r3189001228
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -147,10 +147,10 @@ stdenv.mkDerivation (
> [...]
>        replaceVars ./dashboard-v3-add.patch {
>          # FIXME web.archive.org link can be replace once https://github.com/netdata/netdata-cloud/issues/1081 resolved
> -        # last update 04/01/2025 04:45:14
> +        # last update 10/12/2025 21:25:17
>          dashboardTarball = fetchurl {
> -          url = "https://web.archive.org/web/20250401044514/https://app.netdata.cloud/agent.tar.gz";
> -          hash = "sha256-NtmM1I3VrvFErMoBl+w63Nt0DzOOsaB98cxE/axm8mE=";
> +          url = "https://web.archive.org/web/20251210212517if_/https://app.netdata.cloud/agent.tar.gz";

Good find. This does work but I removed it.
