From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karing, clashmi: drop
Date: Sun, 01 Feb 2026 19:36:31 +0000
Message-ID: <483561.rc2751854853@nixpkgs.nixlore.dev>
In-Reply-To: <483561.patch.2e3379df4997@nixpkgs.nixlore.dev>
References: <483561@nixpkgs.nixlore.dev> <483561.patch.2e3379df4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483561#discussion_r2751854853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -471,6 +471,7 @@ mapAliases {
>    clang_15 = throw "clang_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
>    clang_16 = throw "clang_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
>    clang_17 = throw "clang_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
> +  clashmi = throw "'clashmi' has been removed, as it is unmaintained"; # Added 2026-01-31

```suggestion
  clashmi = throw "'clashmi' has been removed, as it is unmaintained in nixpkgs"; # Added 2026-01-31
```
