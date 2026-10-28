From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpkali: drop
Date: Wed, 28 Oct 2026 19:00:46 +0000
Message-ID: <580180.rc4404858134@nixpkgs.nixlore.dev>
In-Reply-To: <580180.rc4404736448@nixpkgs.nixlore.dev>
References: <580180@nixpkgs.nixlore.dev> <580180.rc4404736448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580180#discussion_r4404858134
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2642,6 +2641,7 @@ mapAliases {
>    tclvfs = throw "'tclvfs' has been renamed to/replaced by 'tclPackages.tclvfs'"; # Converted to throw 2025-10-27
>    tclx = throw "'tclx' has been renamed to/replaced by 'tclPackages.tclx'"; # Converted to throw 2025-10-27
>    tcp-cutter = throw "tcp-cutter has been removed because it fails to compile and the source url is dead"; # Added 2025-05-25
> +  tcpkali = throw "tcpkali has been removed as t source code repository is gone"; # Added 2026-10-28

Huh, I seem to have fatfingered. Thank you!
