From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autopanosiftc: drop
Date: Tue, 07 Oct 2025 19:31:33 +0000
Message-ID: <449025.rc2411686465@nixpkgs.nixlore.dev>
In-Reply-To: <449025.patch.b98fb4b5563c@nixpkgs.nixlore.dev>
References: <449025@nixpkgs.nixlore.dev> <449025.patch.b98fb4b5563c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449025#discussion_r2411686465
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -486,6 +486,7 @@ mapAliases {
>    autoconf213 = throw "'autoconf213' has been removed in favor of 'autoconf'"; # Added 2025-07-21
>    autoconf264 = throw "'autoconf264' has been removed in favor of 'autoconf'"; # Added 2025-07-21
>    automake111x = throw "'automake111x' has been removed in favor of 'automake'"; # Added 2025-07-21
> +  autopanosiftc = throw "'autopanosiftc' has been removed, as it is unmaintained upstream"; # Added 2025-10-07

Nit, i like to give info about since when something was unmaintained. 2009 is much worse than 2024, for example.
```suggestion
  autopanosiftc = throw "'autopanosiftc' has been removed, as it is unmaintained upstream since <year>"; # Added 2025-10-07
```
