From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: drop unused lua input
Date: Mon, 05 Oct 2026 11:33:23 +0000
Message-ID: <570393.c5993596269@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393#issuecomment-5993596269
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Under what criteria is it unused? In the sense that it compiles the version _anyway_? Because it is better to compile the same things fewer times, obviously.

Hi,

More information is here https://github.com/NixOS/nixpkgs/issues/570322
That explain why is not used.
For your package : ` bam (lua5_3 → drop): Builds its vendored Lua 5.3. cc @7c6f434c`

Best Regards
