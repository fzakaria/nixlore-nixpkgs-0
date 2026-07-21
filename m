From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ags, astal: drop myself from maintainers
Date: Tue, 21 Jul 2026 16:26:21 +0000
Message-ID: <544276.rc3623871136@nixpkgs.nixlore.dev>
In-Reply-To: <544276.patch.26fcc19435cd@nixpkgs.nixlore.dev>
References: <544276@nixpkgs.nixlore.dev> <544276.patch.26fcc19435cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544276#discussion_r3623871136
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
> @@ -65,7 +65,7 @@ let
>          meta = {
>            homepage = "https://aylur.github.io/astal/guide/libraries/${website-path}";
>            license = lib.licenses.lgpl21;
> -          maintainers = with lib.maintainers; [ PerchunPak ];
> +          maintainers = with lib.maintainers; [ ];

Should I remove the line entirely?
