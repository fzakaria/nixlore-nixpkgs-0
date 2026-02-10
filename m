From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lycheeslicer: rename from LycheeSlicer
Date: Tue, 10 Feb 2026 15:10:31 +0000
Message-ID: <488478.rc2788541246@nixpkgs.nixlore.dev>
In-Reply-To: <488478.patch.84fc4ea7deb9@nixpkgs.nixlore.dev>
References: <488478@nixpkgs.nixlore.dev> <488478.patch.84fc4ea7deb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488478#discussion_r2788541246
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1216,6 +1208,7 @@ mapAliases {
>    lxde.lxsession = throw "'lxsession' has been moved to top-level. Use 'lxsession' directly"; # Added 2025-08-31
>    lxde.lxtask = throw "'lxtask' has been moved to top-level. Use 'lxtask' directly"; # Added 2025-08-31
>    lxdvdrip = throw "'lxdvdrip' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
> +  LycheeSlicer = lycheeslicer; # Added 2026-02-08

Let's add a warning here immediately.
