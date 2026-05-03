From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidb: removal
Date: Sun, 03 May 2026 22:18:50 +0000
Message-ID: <516256.rc3178854511@nixpkgs.nixlore.dev>
In-Reply-To: <516256.patch.f641f8c16dfc@nixpkgs.nixlore.dev>
References: <516256@nixpkgs.nixlore.dev> <516256.patch.f641f8c16dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516256#discussion_r3178854511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2036,6 +2036,7 @@ mapAliases {
>    thunderbird-128 = throw "Thunderbird 128 support ended in August 2025"; # Added 2025-09-30
>    thunderbird-128-unwrapped = throw "Thunderbird 128 support ended in August 2025"; # Added 2025-09-30
>    ticpp = throw "'ticpp' has been removed due to being unmaintained"; # Added 2025-09-10
> +  tidb = throw "TiDB has been removed because of hard dependency of TiKV as it is hard to package"; # Added 2026-05-03

```suggestion
  tidb = throw "TiDB has been removed because of hard dependency on TiKV which is challenging to package"; # Added 2026-05-03
```
