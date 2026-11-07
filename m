From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dragonfly: rename to dragonfly2
Date: Sat, 07 Nov 2026 20:17:19 +0000
Message-ID: <584623.rc4503580456@nixpkgs.nixlore.dev>
In-Reply-To: <584623.patch.16b1eed94580@nixpkgs.nixlore.dev>
References: <584623@nixpkgs.nixlore.dev> <584623.patch.16b1eed94580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584623#discussion_r4503580456
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -238,6 +238,7 @@ mapAliases {
>    dns = throw "'dns' has been renamed to/replaced by 'dnspython'"; # Converted to throw 2025-10-29
>    docker_pycreds = throw "'docker_pycreds' has been renamed to/replaced by 'docker-pycreds'"; # Converted to throw 2025-10-29
>    dogpile_cache = throw "'dogpile_cache' has been renamed to/replaced by 'dogpile-cache'"; # Converted to throw 2025-10-29
> +  dragonfly = warnAlias "'dragonfly' has been renamed to 'dragonfly2'" dragonfly2; # Added 2026-11-07

please make the rename implicit for now
```suggestion
  dragonfly = dragonfly2; # Added 2026-11-07
```
