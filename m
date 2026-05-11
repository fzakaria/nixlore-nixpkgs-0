From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Mon, 11 May 2026 07:48:05 +0000
Message-ID: <508784.rc3217125826@nixpkgs.nixlore.dev>
In-Reply-To: <508784.patch.d01ea0a16cb0@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev> <508784.patch.d01ea0a16cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#discussion_r3217125826
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -141,16 +141,19 @@ stdenv.mkDerivation (
> [...]
>      ++ lib.optional withCloudUi (
>        replaceVars ./dashboard-v3-add.patch {
>          # FIXME web.archive.org link can be replace once https://github.com/netdata/netdata-cloud/issues/1081 resolved
> -        # last update 04/01/2025 04:45:14
> -        dashboardTarball = fetchurl {
> -          url = "https://web.archive.org/web/20250401044514/https://app.netdata.cloud/agent.tar.gz";
> -          hash = "sha256-NtmM1I3VrvFErMoBl+w63Nt0DzOOsaB98cxE/axm8mE=";
> +        # last update 10/12/2025 21:25:17

nit: this used to be a US date (mm/dd/yyyy)
