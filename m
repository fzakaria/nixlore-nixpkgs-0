From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec-mkhl: drop
Date: Sun, 18 Jan 2026 09:02:52 +0000
Message-ID: <480126.rc2702240761@nixpkgs.nixlore.dev>
In-Reply-To: <480126.patch.8ec8657b0ad4@nixpkgs.nixlore.dev>
References: <480126@nixpkgs.nixlore.dev> <480126.patch.8ec8657b0ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480126#discussion_r2702240761
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1775,6 +1775,10 @@ mapAliases {
>    wxGTK33 = wxwidgets_3_3; # Added 2025-07-20
>    xbrightness = throw "'xbrightness' has been removed as it is unmaintained"; # Added 2025-08-28
>    xbursttools = throw "'xbursttools' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-12
> +  xdg-terminal-exec-mkhl = warnAlias "
> +    'xdg-terminal-exec-mkhl' has been removed due to being behind the xdg-terminal-exec spec for too long,

Is it fully compatible with the software you suggest?
