From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: 2.19.4 -> 2.20.0
Date: Tue, 11 Nov 2025 16:15:30 +0000
Message-ID: <458928.rc2514832464@nixpkgs.nixlore.dev>
In-Reply-To: <458928.patch.47b2c8d0affd@nixpkgs.nixlore.dev>
References: <458928@nixpkgs.nixlore.dev> <458928.patch.47b2c8d0affd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458928#discussion_r2514832464
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -289,6 +289,10 @@ mapAliases {
>    animeko = throw "'animeko' has been removed since it is unmaintained"; # Added 2025-08-20
>    ansible-language-server = throw "ansible-language-server was removed, because it was unmaintained in nixpkgs."; # Added 2025-09-24
>    ansible-later = throw "ansible-later has been discontinued. The author recommends switching to ansible-lint"; # Added 2025-08-24
> +  ansible_2_16 = throw "ansible_2_16 has been removed, as it is EOL"; # Added 2025-11-10
> +  ansible_2_17 = throw "ansible_2_17 has been removed, as it is EOL"; # Added 2025-11-10
> +  ansible_2_18 = throw "ansible_2_18 has been removed to reduce overriding leaf packages, see #421201"; # Added 2025-11-10

```suggestion
  ansible_2_18 = throw "ansible_2_18 has been removed; use overridePythonAttrs if you need a specific version"; # Added 2025-11-10
```
