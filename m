From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmeter: fix html generation + install check phase
Date: Sun, 07 Dec 2025 06:13:57 +0000
Message-ID: <460981.rc2596016392@nixpkgs.nixlore.dev>
In-Reply-To: <460981.rc2594993988@nixpkgs.nixlore.dev>
References: <460981@nixpkgs.nixlore.dev> <460981.rc2594993988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460981#discussion_r2596016392
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmeter/package.nix b/pkgs/by-name/jm/jmeter/package.nix
> @@ -20,38 +21,167 @@ stdenv.mkDerivation rec {
>      jre
>    ];
>  
> +  # Wrapper script to handle read-only Nix store files for JMeter report generation

Yea. I am going to move the package to that so we can apply patches.
