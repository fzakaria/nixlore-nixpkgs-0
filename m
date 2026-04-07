From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: dont inherit NIXPKGS_QT6_QML_IMPORT_PATH
Date: Tue, 07 Apr 2026 22:40:00 +0000
Message-ID: <507734.c4202631044@nixpkgs.nixlore.dev>
In-Reply-To: <507734@nixpkgs.nixlore.dev>
References: <507734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507734#issuecomment-4202631044
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No matter how unfortunate, it seems like a packaging issue to me. I use nix with the expectation that every package should "just work", without worrying about version incompatibility.

Yeah, but environment variables, do leak to child processes, and nix can do nothing about that.
