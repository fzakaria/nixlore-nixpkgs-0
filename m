From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: drop packages unmaintained upstream
Date: Fri, 02 Jan 2026 07:19:25 +0000
Message-ID: <476061.rc2656985485@nixpkgs.nixlore.dev>
In-Reply-To: <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev> <476061.patch.0e01530cff2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061#discussion_r2656985485
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1687,6 +1699,7 @@ mapAliases {
>    vdirsyncerStable = throw "'vdirsyncerStable' has been renamed to/replaced by 'vdirsyncer'"; # Converted to throw 2025-10-27
>    ventoy-bin = throw "'ventoy-bin' has been renamed to/replaced by 'ventoy'"; # Converted to throw 2025-10-27
>    ventoy-bin-full = throw "'ventoy-bin-full' has been renamed to/replaced by 'ventoy-full'"; # Converted to throw 2025-10-27
> +  verco = throw "'verco' has been removed, as it has been unmaintained since 2023"; # Added 2026-01-01

Found 5 consumers. There seems to be no more mercurial tui.
