From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr: 2.87.01 -> 3.06.00
Date: Sat, 17 Oct 2026 00:53:47 +0000
Message-ID: <572724.rc4300582707@nixpkgs.nixlore.dev>
In-Reply-To: <572724.patch.99b149ccd7b4@nixpkgs.nixlore.dev>
References: <572724@nixpkgs.nixlore.dev> <572724.patch.99b149ccd7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572724#discussion_r4300582707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2560,6 +2560,11 @@ mapAliases {
>    tclx = throw "'tclx' has been renamed to/replaced by 'tclPackages.tclx'"; # Converted to throw 2025-10-27
>    tcp-cutter = throw "tcp-cutter has been removed because it fails to compile and the source url is dead"; # Added 2025-05-25
>    tcptrace = throw "tcptrace has been removed as it was broken and upstream is gone"; # Added 2026-02-02
> +  tdarr-node = warnAlias "'tdarr-node' has been moved to 'tdarr.node'" tdarr.node; # Added 2026-10-11

this also
