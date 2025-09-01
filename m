From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce multiple versions of ZLS
Date: Mon, 01 Sep 2025 10:34:19 +0000
Message-ID: <438854.rc2313576762@nixpkgs.nixlore.dev>
In-Reply-To: <438854@nixpkgs.nixlore.dev>
References: <438854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438854#discussion_r2313576762
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2554,6 +2554,7 @@ mapAliases {
>    zimlib = throw "'zimlib' has been removed because it was an outdated and unused version of 'libzim'"; # Added 2025-03-07
>    zinc = zincsearch; # Added 2023-05-28
>    zint = zint-qt; # Added 2025-05-15
> +  zls = zls_0_14; # Added 2025-08-31

People might want to just use the version in sync of zig, but what if people enabled `allowAliases = false`? I think this should be done in `all-packages.nix` instead.
