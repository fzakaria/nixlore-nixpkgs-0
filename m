From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnatspec: 0.3.0 -> 0.3.3
Date: Mon, 25 May 2026 22:31:33 +0000
Message-ID: <522070.rc3300168560@nixpkgs.nixlore.dev>
In-Reply-To: <522070.patch.2467b96f145c@nixpkgs.nixlore.dev>
References: <522070@nixpkgs.nixlore.dev> <522070.patch.2467b96f145c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522070#discussion_r3300168560
X-GitHub-Login: pbsds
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

seems this is now a redirect to https://github.com/Etersoft/libnatspec
