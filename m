From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fauna-shell: drop
Date: Sun, 01 Nov 2026 22:38:21 +0000
Message-ID: <581968.rc4437651235@nixpkgs.nixlore.dev>
In-Reply-To: <581968.patch.e26d84c39c98@nixpkgs.nixlore.dev>
References: <581968@nixpkgs.nixlore.dev> <581968.patch.e26d84c39c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581968#discussion_r4437651235
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -871,6 +871,7 @@ mapAliases {
>    fastJson = warnAlias "'fastJson' has been renamed to 'libfastjson'" libfastjson; # Added 2026-02-08
>    fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
>    fastpotify = warnAlias "'fastpotify' has been renamed to 'spotifast'" spotifast; # Added 2026-09-15
> +  fauna-shlel = throw "'fauna-shell' has been removed as it is not compatible with Node.js 24 or newer."; # Added 2026-11-01

```suggestion
  fauna-shell = throw "'fauna-shell' has been removed as it is not compatible with Node.js 24 or newer."; # Added 2026-11-01
```
