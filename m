From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.disnake: fix build with pytest-asyncio 1.4
Date: Wed, 25 Nov 2026 21:15:59 +0000
Message-ID: <591214.rc4700962067@nixpkgs.nixlore.dev>
In-Reply-To: <591214.patch.d874fa00a148@nixpkgs.nixlore.dev>
References: <591214@nixpkgs.nixlore.dev> <591214.patch.d874fa00a148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591214#discussion_r4700962067
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix

Perhaps would an update to [2.12.2](https://github.com/DisnakeDev/disnake/releases/tag/v2.12.2) help with the warning and the failing test.
