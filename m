From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: drop
Date: Fri, 16 Jan 2026 01:17:17 +0000
Message-ID: <480522.rc2696512393@nixpkgs.nixlore.dev>
In-Reply-To: <480522.patch.534171829931@nixpkgs.nixlore.dev>
References: <480522@nixpkgs.nixlore.dev> <480522.patch.534171829931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480522#discussion_r2696512393
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -296,6 +296,7 @@ mapAliases {
>    ansible_2_17 = throw "ansible_2_17 has been removed, as it is EOL"; # Added 2025-11-10
>    ansible_2_18 = throw "ansible_2_18 has been removed; use overridePythonAttrs if you need a specific version"; # Added 2025-11-10
>    ansible_2_19 = throw "ansible_2_19 has been removed; use overridePythonAttrs if you need a specific version"; # Added 2025-11-10
> +  antibody = throw "antibody has been removed because it was depreacted and archived upstream. Consider using antidote instead"; # Added 2026-01-16

```suggestion
  antibody = throw "antibody has been removed because it was deprecated and archived upstream. Consider using antidote instead"; # Added 2026-01-16
```
