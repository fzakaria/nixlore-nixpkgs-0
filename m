From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: 2.0.1-unstable-2025-09-26 -> 2.1.2
Date: Thu, 26 Feb 2026 14:39:53 +0000
Message-ID: <485467.c3967058547@nixpkgs.nixlore.dev>
In-Reply-To: <485467@nixpkgs.nixlore.dev>
References: <485467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485467#issuecomment-3967058547
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's also good to add a desktop item for mtk_gui
> 
> Will add it on the next version bump, because that one will presumably include `52-mtk.rules`.

I guess we can package "mtk-udev-rules" which include both legacy spflashtool rules and mtkclient rules
https://github.com/dmfrpro/nur-packages/blob/main/pkgs/mtk-udev-rules/52-mtk.rules
