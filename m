From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: drop
Date: Thu, 08 Jan 2026 21:42:15 +0000
Message-ID: <451240.rc2674002517@nixpkgs.nixlore.dev>
In-Reply-To: <451240.patch.409ca1f99f30@nixpkgs.nixlore.dev>
References: <451240@nixpkgs.nixlore.dev> <451240.patch.409ca1f99f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451240#discussion_r2674002517
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1418,6 +1418,7 @@ mapAliases {
>    quorum = throw "'quorum' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-07
>    qv2ray = throw "'qv2ray' has been removed as it was unmaintained"; # Added 2025-06-03
>    ra-multiplex = lib.warnOnInstantiate "'ra-multiplex' has been renamed to/replaced by 'lspmux'" lspmux; # Added 2025-10-27
> +  radiance = throw "'radiance' has been removed as it was broken for a long time"; # Added 2025-01-02

```suggestion
  radiance = throw "'radiance' has been removed as it was broken for a long time"; # Added 2026-01-02
```
