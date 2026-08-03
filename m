From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Mon, 03 Aug 2026 12:23:16 +0000
Message-ID: <516682.rc3703817190@nixpkgs.nixlore.dev>
In-Reply-To: <516682.rc3700888175@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev> <516682.rc3700888175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#discussion_r3703817190
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq-og/package.nix b/pkgs/by-name/lo/logseq-og/package.nix
> @@ -30,13 +30,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "logseq";
> -  version = "0.10.15";
> +  version = "1.0.0";

Upstream did NOT fix Electron 39+ support, the commit you're talking about just bumps the Electron version used.
Upstream is not responding to the issue: https://github.com/logseq/og/issues/32

(The thing that's broken is plugin loading, so if you're not using plugins, using newer electron is fine)
