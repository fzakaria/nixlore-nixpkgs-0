From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Sun, 25 Oct 2026 17:57:33 +0000
Message-ID: <578893.rc4371795524@nixpkgs.nixlore.dev>
In-Reply-To: <578893.patch.8ef15659429d@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev> <578893.patch.8ef15659429d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#discussion_r4371795524
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2087,6 +2087,7 @@ mapAliases {
>    pcmanx-gtk2 = throw "'pcmanx-gtk2' has been removed has gtk2 has reach end of life"; # Added 2026-03-19
>    pcmciaUtils = warnAlias "'pcmciaUtils' has been renamed to 'pcmciautils'" pcmciautils; # Added 2026-02-12
>    pcp = throw "'pcp' has been removed because the upstream repo was archived and it hasn't been updated since 2021"; # Added 2025-09-23
> +  pcre = throw "'pcre' has bee nremoved because it is end of life and was not updated upstream since 2015"; # Added 2026-10-25

```suggestion
  pcre = throw "'pcre' has been removed because it is end of life and was not updated upstream since 2015"; # Added 2026-10-25
```
