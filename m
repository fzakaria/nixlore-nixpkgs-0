From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Fri, 31 Oct 2025 18:18:18 +0000
Message-ID: <451380.rc2482314409@nixpkgs.nixlore.dev>
In-Reply-To: <451380.rc2480846053@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.rc2480846053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2482314409
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -257,6 +257,7 @@ mapAliases {
>    mkdocs-macros = mkdocs-macros-plugin; # added 2025-09-02
>    mkdocs-minify = throw "'mkdocs-minify' has been renamed to/replaced by 'mkdocs-minify-plugin'"; # Converted to throw 2025-10-29
>    mne-python = throw "'mne-python' has been renamed to/replaced by 'mne'"; # Converted to throw 2025-10-29
> +  mpris-server = throw "mpris-server was removed because it is unused"; # added 2025-10-30

Created new PR, see https://github.com/NixOS/nixpkgs/pull/457319.
