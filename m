From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 03 May 2026 08:24:11 +0000
Message-ID: <461881.rc3177840402@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3173081251@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3173081251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3177840402
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix

I was thinking about that but platforms.linux contains mips and a plethora of other architectures that have tiny market share. If there are problems there they're practically on their own since there's probably nobody else to come to for help.

Plus, there's also the question about Minecraft's dependencies itself. Even if PolyMC works, LWJGL (needed by Minecraft) might kick you in the balls. 

So yeah, I could wing it and add all Linux platforms but i have to balance both semantics. Does the launcher only count, or Minecraft itself?
