From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.14.18 -> 2.0.3
Date: Sat, 21 Feb 2026 12:55:16 +0000
Message-ID: <492761.rc2836160913@nixpkgs.nixlore.dev>
In-Reply-To: <492761.patch.afa5b77acea5@nixpkgs.nixlore.dev>
References: <492761@nixpkgs.nixlore.dev> <492761.patch.afa5b77acea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492761#discussion_r2836160913
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
> @@ -99,23 +105,23 @@ stdenv.mkDerivation {
>      substitute \
>        app/pcloud.desktop \
>        share/applications/pcloud.desktop \
> -      --replace 'Name=pcloud' 'Name=pCloud' \

It's been fixed upstream, the file now correctly says `Name=pCloud` to begin with.
