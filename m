From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.virtkey: drop
Date: Sun, 12 Oct 2025 13:33:09 +0000
Message-ID: <451320.rc2424054043@nixpkgs.nixlore.dev>
In-Reply-To: <451320.patch.3e14a9b90ac4@nixpkgs.nixlore.dev>
References: <451320@nixpkgs.nixlore.dev> <451320.patch.3e14a9b90ac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451320#discussion_r2424054043
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2738,6 +2738,7 @@ mapAliases {
>    viper4linux-gui = throw "'viper4linux-gui' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
>    viper4linux = throw "'viper4linux' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
>    virt-manager-qt = throw "'virt-manager-qt' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
> +  virtkey = throw "'virtkey' has been removed, as it was unmatained, abandonned upstream and relying on gtk2."; # Added 2025-10-12

```suggestion
  virtkey = throw "'virtkey' has been removed, as it was unmaintained, abandoned upstream, and relied on gtk2."; # Added 2025-10-12
```
