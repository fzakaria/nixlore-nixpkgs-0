From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnatspec: 0.3.0 -> 0.3.3
Date: Tue, 26 May 2026 05:07:00 +0000
Message-ID: <522070.rc3301334278@nixpkgs.nixlore.dev>
In-Reply-To: <522070.rc3300168560@nixpkgs.nixlore.dev>
References: <522070@nixpkgs.nixlore.dev> <522070.rc3300168560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522070#discussion_r3301334278
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnatspec/package.nix b/pkgs/by-name/li/libnatspec/package.nix
> @@ -1,19 +1,21 @@
> [...]
> -  version = "0.3.0";
> +  version = "0.3.3";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/natspec/libnatspec-${finalAttrs.version}.tar.bz2";
> -    sha256 = "0wffxjlc8svilwmrcg3crddpfrpv35mzzjgchf8ygqsvwbrbb3b7";
> +  src = fetchFromGitHub {
> +    owner = "vitlav";

thank you
