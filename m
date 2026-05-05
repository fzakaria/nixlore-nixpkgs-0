From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: almost-drop KF5
Date: Tue, 05 May 2026 13:46:38 +0000
Message-ID: <513691.rc3188916816@nixpkgs.nixlore.dev>
In-Reply-To: <513691.patch.e12830446f50@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev> <513691.patch.e12830446f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691#discussion_r3188916816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1671,6 +1682,7 @@ mapAliases {
>    plasma-theme-switcher = throw "'plasma-theme-switcher' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
>    platformioPackages.platformio-chrootenv = platformio-chrootenv; # Added 2025-09-04
>    platformioPackages.platformio-core = platformio-core; # Added 2025-09-04
> +  playbar2 = throw "'playbar2' has been removed, as Plasma 5 has reached end of life."; # Added 2026-05-01

```suggestion
  playbar2 = throw "'playbar2' has been removed, as Plasma 5 has reached end of life and it is unmaintained upstream"; # Added 2026-05-01
```
