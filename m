From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spidermonkey_91: drop
Date: Wed, 27 Aug 2025 08:46:29 +0000
Message-ID: <437382.rc2303294039@nixpkgs.nixlore.dev>
In-Reply-To: <437382.patch.0d4577bce493@nixpkgs.nixlore.dev>
References: <437382@nixpkgs.nixlore.dev> <437382.patch.0d4577bce493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437382#discussion_r2303294039
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2173,6 +2173,7 @@ mapAliases {
>    # spidermonkey is not ABI upwards-compatible, so only allow this for nix-shell
>    spidermonkey = throw "'spidermonkey' has been renamed to/replaced by 'spidermonkey_91'"; # Converted to throw 2024-10-17
>    spidermonkey_78 = throw "'spidermonkey_78' has been removed because it was unused."; # Added 2025-02-02
> +  spidermonkey_91 = throw "'spidermoney_91 has been EOL since 2022/09"; # Added 2025-08-26

```suggestion
  spidermonkey_91 = throw "'spidermoney_91' is EOL since 2022/09"; # Added 2025-08-26
```
