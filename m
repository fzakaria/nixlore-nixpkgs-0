From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine: 10.0->11.0 and wine-staging: 10.20->11.1
Date: Fri, 13 Feb 2026 15:18:16 +0000
Message-ID: <484145.c3897770618@nixpkgs.nixlore.dev>
In-Reply-To: <484145@nixpkgs.nixlore.dev>
References: <484145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484145#issuecomment-3897770618
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> anyways, i have fixed the remaining packages that depend on wine (`vtfedit`, `yabridge`) and hopefully those work now.

Unfortunately, replacing `wineWowPackages` with `wineWow64Packages` broke yabridge and wineasio: https://github.com/NixOS/nixpkgs/issues/490049, https://github.com/NixOS/nixpkgs/issues/490101
