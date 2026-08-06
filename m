From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: drop
Date: Thu, 06 Aug 2026 13:44:18 +0000
Message-ID: <545128.rc3729285205@nixpkgs.nixlore.dev>
In-Reply-To: <545128.patch.3e3a8a802555@nixpkgs.nixlore.dev>
References: <545128@nixpkgs.nixlore.dev> <545128.patch.3e3a8a802555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545128#discussion_r3729285205
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1769,6 +1764,7 @@ mapAliases {
>    openmodelica = throw "'openmodelica' has been removed as it was unmaintained in nixpkgs and depends on insecure&unmtaintained qtwebkit"; # Added 2026-04-26
>    openmpCheckPhaseHook = warnAlias "'openmpCheckPhaseHook' has been renamed to 'checkPhaseThreadLimitHook' to reflect its handling of all known thread-limiting mechanisms during check phase" checkPhaseThreadLimitHook; # Added 2026-07-09
>    openmw-tes3mp = throw "'openmw-tes3mp' has been removed due to lack of maintenance upstream"; # Added 2025-08-30
> +  openssl_1_1 = throw "'openssl_1_1' has been removed, becaues it was end of life'"; # Added 2026-07-24

```suggestion
  openssl_1_1 = throw "'openssl_1_1' has been removed, because it was end of life'"; # Added 2026-07-24
```
