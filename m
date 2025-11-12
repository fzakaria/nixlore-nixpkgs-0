From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: remove nim1 EOL
Date: Wed, 12 Nov 2025 15:33:51 +0000
Message-ID: <460946.rc2518790940@nixpkgs.nixlore.dev>
In-Reply-To: <460946@nixpkgs.nixlore.dev>
References: <460946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460946#discussion_r2518790940
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1254,7 +1254,7 @@ assertNoAdditions {
>        };
>      in
>      super.fruzzy.overrideAttrs (old: {
> -      buildInputs = [ nim1 ];
> +      buildInputs = [ nim ];

Opened https://github.com/NixOS/nixpkgs/pull/460962
