From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unifi: drop
Date: Tue, 26 Aug 2025 00:22:32 +0000
Message-ID: <436943.rc2299417323@nixpkgs.nixlore.dev>
In-Reply-To: <436943.patch.6a6408eb90f9@nixpkgs.nixlore.dev>
References: <436943@nixpkgs.nixlore.dev> <436943.patch.6a6408eb90f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436943#discussion_r2299417323
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -828,6 +828,7 @@ mapAliases ({
>    ufoLib2 = ufolib2; # added 2024-01-07
>    ukrainealarm = throw "ukrainealarm has been removed, as it has been replaced as a home-assistant dependency by uasiren."; # added 2024-01-05
>    unblob-native = throw "unblob-native has been removed because its functionality is merged into unblob 25.4.14."; # Added 2025-05-02
> +  unifi = throw "'unify' has been removed as upstream was archived in 2017"; # Added 2025-08-25

```suggestion
  unifi = throw "'unifi' has been removed as upstream was archived in 2017"; # Added 2025-08-25
```
