From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcx: 2025.08.17 -> 2025.09.10
Date: Thu, 11 Sep 2025 06:40:06 +0000
Message-ID: <441739.rc2338889730@nixpkgs.nixlore.dev>
In-Reply-To: <441739.rc2338051074@nixpkgs.nixlore.dev>
References: <441739@nixpkgs.nixlore.dev> <441739.rc2338051074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441739#discussion_r2338889730
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
> @@ -12,16 +12,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "vrcx-team";
>      repo = "VRCX";
> -    # v2025.08.17 tag didn't bump the version
> -    rev = "fa10af8acaef6ca23866cee6fc80b1b0b0038ca5";
> -    hash = "sha256-j/NGym4tGcazDcWtiPqxHbBCbHCkkuysd+cMUPAj6Rc=";
> +    rev = "b233bbc299fca9a956db387b83d90a4dbba61175";

given that upstream hasnt always bumped version numbers with the tagged releases i figured it would just be easier to continue using a rev as it might happen again in the next release, but if you feel like it is needed i can change it to using the tag
