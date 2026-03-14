From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-vpn: init darwin at 6.4.0
Date: Sat, 14 Mar 2026 00:36:48 +0000
Message-ID: <493265.rc2934351639@nixpkgs.nixlore.dev>
In-Reply-To: <493265.patch.5a05e8011bea@nixpkgs.nixlore.dev>
References: <493265@nixpkgs.nixlore.dev> <493265.patch.5a05e8011bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493265#discussion_r2934351639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1635,6 +1635,7 @@ mapAliases {
>    protonup = throw "'protonup' has been renamed to/replaced by 'protonup-ng'"; # Converted to throw 2025-10-27
>    protonvpn-cli = throw "protonvpn-cli source code was removed from upstream. Use proton-vpn-cli instead."; # Added 2025-10-16
>    protonvpn-cli_2 = throw "protonvpn-cli_2 has been removed due to being deprecated. Use proton-vpn-cli instead."; # Added 2025-10-16
> +  protonvpn-gui = throw "'protonvpn-gui' has been renamed to/replaced by 'proton-vpn'"; # Added 2026-02-23

```suggestion
  protonvpn-gui = warnAlias "'protonvpn-gui' has been renamed to/replaced by 'proton-vpn'" proton-vpn; # Added 2026-02-23
```
