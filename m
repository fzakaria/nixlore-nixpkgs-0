From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neofetch: improve documentation of removal
Date: Sun, 10 May 2026 15:45:02 +0000
Message-ID: <518497.rc3215093635@nixpkgs.nixlore.dev>
In-Reply-To: <518497.rc3214742664@nixpkgs.nixlore.dev>
References: <518497@nixpkgs.nixlore.dev> <518497.rc3214742664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518497#discussion_r3215093635
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1471,7 +1471,7 @@ mapAliases {
>    nekoray = lib.warnOnInstantiate "nekoray has been renamed to throne" throne; # Added 2025-11-10
>    neo4j-desktop = throw "neo4j-desktop has been removed as it was out-of-date"; # Added 2025-11-01
>    neocities-cli = throw "'neocities-cli' has been renamed to/replaced by 'neocities'"; # Converted to throw 2025-10-27
> -  neofetch = throw "'neofetch' has been removed because it is unmaintained upstream. Consider using 'fastfetch' instead."; # Added 2026-03-02
> +  neofetch = throw "'neofetch' has been removed because it was unmaintained upstream. Consider using the updated fork 'neowofetch' provided by the 'hyfetch' package or the alternative 'fastfetch' instead."; # Added 2026-03-02

I usually go with "has been removed because it _was_ unmaintained upstream" because at evaluation time, that's a past condition that led to the removal decision. "is" at evaluation time implies the project is still currently unmaintained, which may or may not remain true forever.

That said, `aliases.nix` is pretty inconsistent in this regard already, so let me know if you'd like to see it changed back anyway and I'll push an update. :)
