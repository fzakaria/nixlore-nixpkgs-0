From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Fri, 02 Jan 2026 07:15:33 +0000
Message-ID: <476061.rc2656981710@nixpkgs.nixlore.dev>
In-Reply-To: <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev> <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061#discussion_r2656981710
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -474,6 +484,7 @@ mapAliases {
>    cpr = warnAlias "'cpr' has been renamed to/replaced by 'libcpr'" libcpr; # Added 2025-11-17
>    crabfit-api = throw "'crabfit-api' has been removed because it is unmaintained upstream and insecure."; # Added 2025-11-29
>    crabfit-frontend = throw "'crabfit-frontend' has been removed because it is unmaintained upstream and it is to be used with 'crabfit-api', which is insecure."; # Added 2025-11-29
> +  crabz = throw "'crabz' has been removed, as it has been unmaintained since march 2024"; # Added 2026-01-01

Found 9 consumers
