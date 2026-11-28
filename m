From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pharo: 10.3.4+3.884643b -> 10.3.13
Date: Sat, 28 Nov 2026 21:56:32 +0000
Message-ID: <584815.rc4728962106@nixpkgs.nixlore.dev>
In-Reply-To: <584815.rc4726829521@nixpkgs.nixlore.dev>
References: <584815@nixpkgs.nixlore.dev> <584815.rc4726829521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584815#discussion_r4728962106
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/pharo/package.nix b/pkgs/by-name/ph/pharo/package.nix

can't use gitUpdater here since the source url embeds the short commit of the tag and it'd only bump the version, so i wrote a small updateScript that also rewrites the commit and then calls update-source-version
