From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.objax: drop
Date: Sat, 04 Oct 2025 08:58:32 +0000
Message-ID: <448426.rc2403862182@nixpkgs.nixlore.dev>
In-Reply-To: <448426.patch.a0e67364b33c@nixpkgs.nixlore.dev>
References: <448426@nixpkgs.nixlore.dev> <448426.patch.a0e67364b33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448426#discussion_r2403862182
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -491,6 +491,7 @@ mapAliases ({
>    ntlm-auth = throw "ntlm-auth has been removed, because it relies on the md4 implementation provided by openssl. Use pyspnego instead.";
>    oauth = throw "oauth has been removed as it is unmaintained"; # added 2025-05-16
>    oauth2 = throw "oauth2 has been removed as it is unmaintained"; # added 2025-05-16
> +  objax = throw "objax has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04

```suggestion
  objax = throw "objax has been removed because the upstream project was archived."; # Added 2025-10-04
```
Another reason for removing it is that it is actually archived.
