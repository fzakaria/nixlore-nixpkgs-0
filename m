From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fonts/gdouros: fix dead source
Date: Thu, 26 Nov 2026 12:14:06 +0000
Message-ID: <593521.rc4708196379@nixpkgs.nixlore.dev>
In-Reply-To: <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev> <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521#discussion_r4708196379
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
> @@ -95,6 +78,6 @@ let
>          license = lib.licenses.unfree;

Per https://metadata.ftp-master.debian.org/changelogs//main/t/ttf-ancient-fonts/ttf-ancient-fonts_2.60-5_copyright (via https://packages.debian.org/sid/fonts-ancient-scripts) this is now incorrect. Debian describe the license as "Douros-Free-Font"; the text doesn't look like it matches any standard Nixpkgs license, but I think it does count as a free license.
