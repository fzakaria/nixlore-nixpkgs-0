From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Tue, 29 Sep 2026 15:35:42 +0000
Message-ID: <541612.rc4135339934@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r4135339934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2694,6 +2694,7 @@ mapAliases {
>    welkin = throw "welkin was removed as it is unmaintained upstream"; # Added 2026-01-01
>    whalebird = throw "'whalebird' has been removed because it was using an EOL electron version"; # Added 2026-03-20
>    whatsapp-for-linux = throw "'whatsapp-for-linux' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Converted to throw 2025-10-27
> +  whisparr = throw "'whisparr' has been removed. You must use a versioned package, e.g. 'whisparr_3'."; # Added 2026-09-27

```suggestion
  whisparr = throw "'whisparr' has been removed. You must use a versioned package, e.g. 'whisparr_2' or 'whisparr_3'."; # Added 2026-09-27
```
