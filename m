From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Mon, 01 Jun 2026 08:40:06 +0000
Message-ID: <461881.c4590925988@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-4590925988
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan we already discussed the structuredAttrs issue in https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329950616

TL;DR `wrapQtAppsHook` is broken: https://github.com/NixOS/nixpkgs/issues/526275
