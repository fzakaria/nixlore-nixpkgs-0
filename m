From: "bstanderline" <bstanderline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] Zabbix: Multiple versions
Date: Fri, 15 May 2026 16:12:58 +0000
Message-ID: <517677.rc3249488024@nixpkgs.nixlore.dev>
In-Reply-To: <517677.rc3249218763@nixpkgs.nixlore.dev>
References: <517677@nixpkgs.nixlore.dev> <517677.rc3249218763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517677#discussion_r3249488024
X-GitHub-Login: bstanderline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1845,6 +1845,7 @@ mapAliases {
>    yeahwm = throw "'yeahwm' has been removed, as it was broken and unmaintained upstream."; # Added 2025-06-12
>    yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
>    yubikey-personalization-gui = throw "'yubikey-personalization-gui' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
> +  zabbix72 = throw "'zabbix72' was removed as it has reached its end of life"; # Added 2026-02-11

@LeSuisse could you review the latest commits please? I've not done this before!
