From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: fix missing gnused in vpnc-script wrapper
Date: Sat, 26 Sep 2026 00:21:26 +0000
Message-ID: <566994.rc4109526585@nixpkgs.nixlore.dev>
In-Reply-To: <566994.rc4109472631@nixpkgs.nixlore.dev>
References: <566994@nixpkgs.nixlore.dev> <566994.rc4109472631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566994#discussion_r4109526585
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
> @@ -141,6 +142,7 @@ rustPlatform.buildRustPackage {
>              coreutils
>              gawk
>              gnugrep
> +            gnused

I only fixed the sed bit because it's what was tripping me up, but will add the others too. I'll check if coreutils are on the path.
