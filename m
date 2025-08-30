From: "Jylhis" <Jylhis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: migrate to pkgs/by-name, use qt6
Date: Sat, 30 Aug 2025 17:38:03 +0000
Message-ID: <438676.rc2312034805@nixpkgs.nixlore.dev>
In-Reply-To: <438676.rc2312030459@nixpkgs.nixlore.dev>
References: <438676@nixpkgs.nixlore.dev> <438676.rc2312030459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438676#discussion_r2312034805
X-GitHub-Login: Jylhis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2230,6 +2230,8 @@ mapAliases {
>    z3_4_8 = throw "'z3_4_8' has been removed in favour of the latest version. Use 'z3'."; # Added 2025-05-18
>    zabbix50 = throw "'zabbix50' has been removed, it would have reached its End of Life a few days after the release of NixOS 25.05. Consider upgrading to 'zabbix60' or 'zabbix70'.";
>    zabbix64 = throw "'zabbix64' has been removed because it reached its End of Life. Consider upgrading to 'zabbix70'.";
> +  zeal-qt5 = throw "zeal-qt5 has been replaced by zeal"; # Added 2025-08-31
> +  zeal-qt6 = throw "zeal-qt6 has been replaced by zeal"; # Added 2025-08-31

I added the warning for `zeal-qt6` . For the qt5 version, is it preferred to keep it around for a while before removing it or should I keep the `throw` on that one?
