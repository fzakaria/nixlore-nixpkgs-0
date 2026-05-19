From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] x265: fix i686 build
Date: Tue, 19 May 2026 22:37:10 +0000
Message-ID: <521388.c4492654850@nixpkgs.nixlore.dev>
In-Reply-To: <521388@nixpkgs.nixlore.dev>
References: <521388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521388#issuecomment-4492654850
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, how did you notice this failure on staging? Is there a hydra staging jobset I'm not aware of, or are you locally checking staging for regressions? Also, are you specifically testing the i686 set, or is there some multilib depender of this package (perhaps steam?)?

Just testing `staging` for regressions. `i686` packages are a `wineWow64Packages.waylandFull` dependency on by desktop.
