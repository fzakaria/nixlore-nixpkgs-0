From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_8: drop
Date: Wed, 08 Jul 2026 15:30:22 +0000
Message-ID: <539222.rc3545258645@nixpkgs.nixlore.dev>
In-Reply-To: <539222.patch.020298927184@nixpkgs.nixlore.dev>
References: <539222@nixpkgs.nixlore.dev> <539222.patch.020298927184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539222#discussion_r3545258645
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1831,6 +1831,7 @@ mapAliases {
>    pltScheme = throw "'pltScheme' has been renamed to/replaced by 'racket'"; # Converted to throw 2025-10-27
>    plv8 = throw "'plv8' has been removed. Use 'postgresqlPackages.plv8' instead."; # Added 2025-07-19
>    pn = throw "'pn' has been removed as upstream was archived in 2020"; # Added 2025-10-17
> +  pnpm_8 = throw "'pnpm_8' has been removed as it hasn't been updated since 2024"; # Added 2026-07-07

```suggestion
  pnpm_8 = throw "'pnpm_8' has been removed as it hasn't been updated since 2024, please use 'pnpm'. "; # Added 2026-07-07
```
