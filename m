From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl_oqs, oqs-provider: drop
Date: Sun, 06 Dec 2026 15:07:42 +0000
Message-ID: <598125.rc4817352362@nixpkgs.nixlore.dev>
In-Reply-To: <598125.patch.da911c8dd0e3@nixpkgs.nixlore.dev>
References: <598125@nixpkgs.nixlore.dev> <598125.patch.da911c8dd0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598125#discussion_r4817352362
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2148,6 +2148,7 @@ mapAliases {
>    openssl_3_6 = throw "'openssl_3_6' has been removed, due to upstream end of life on 2026-11-01"; # Added 2026-10-25
>    openssl_4_0 = throw "'openssl_4_0' has been removed, due to upstream end of life on 2027-05-14"; # Added 2026-10-23
>    openssl_legacy = throw "'openssl_legacy' has been removed. It was a helper in the migration from OpenSSL 1.1 to 3.0 which is now obsolete"; # Added 2026-12-05
> +  openssl_oqs = throw "'openssl_oqs' has been removed. It has been obsoleted by PQ cryptop adoption in mainline OpenSSL 3.5+"; # Added 2026-12-05

```suggestion
  openssl_oqs = throw "'openssl_oqs' has been removed. It has been obsoleted by PQ crypto adoption in mainline OpenSSL 3.5+"; # Added 2026-12-05
```
typo?
