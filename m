From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] karing, clashmi: drop
Date: Sun, 01 Feb 2026 19:36:39 +0000
Message-ID: <483561.rc2751854977@nixpkgs.nixlore.dev>
In-Reply-To: <483561.patch.2e3379df4997@nixpkgs.nixlore.dev>
References: <483561@nixpkgs.nixlore.dev> <483561.patch.2e3379df4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483561#discussion_r2751854977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -895,6 +896,7 @@ mapAliases {
>    kanidmWithSecretProvisioning_1_5 = throw "'kanidmWithSecretProvisioning_1_5' has been removed as it has reached end of life"; # Added 2026-01-29
>    kanidmWithSecretProvisioning_1_6 = throw "'kanidmWithSecretProvisioning_1_6' has been removed as it has reached end of life"; # Added 2026-01-29
>    kapitano = throw "'kapitano' has been removed, as it is unmaintained upstream"; # Added 2025-10-29
> +  karing = throw "'karing' has been removed, as it is unmaintained"; # Added 2026-01-31

```suggestion
  karing = throw "'karing' has been removed, as it is unmaintained in nixpkgs"; # Added 2026-01-31
```
