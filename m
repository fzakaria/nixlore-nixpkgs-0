From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciinema: 2.4.0 -> 3.2.0; asciinema_3 -> asciinema
Date: Fri, 08 May 2026 14:42:31 +0000
Message-ID: <517748.rc3209408859@nixpkgs.nixlore.dev>
In-Reply-To: <517748.patch.2d41ad2cf461@nixpkgs.nixlore.dev>
References: <517748@nixpkgs.nixlore.dev> <517748.patch.2d41ad2cf461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517748#discussion_r3209408859
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -331,6 +331,8 @@ mapAliases {
>    artichoke = throw "artichoke has been removed due to being archived upstream."; # Added 2025-11-04
>    artim-dark = aritim-dark; # Added 2025-07-27
>    artyFX = openav-artyfx; # Added 2026-02-08
> +  asciinema_3 = warnAlias "'asciinema_3' has been renamed to 'asciinema'" asciinema; # Added 2026-05-07
> +  asciinema_automation = throw "'asciinema_automation' has been removed as it doesn't work with asciinema version 3+"; # Added 2026-05-07

```suggestion
  asciinema-automation = throw "'asciinema-automation' has been removed as it doesn't work with asciinema version 3+"; # Added 2026-05-07
```
