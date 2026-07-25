From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maptool: white screen when opened
Date: Sat, 25 Jul 2026 02:02:01 +0000
Message-ID: <544857.c5076212929@nixpkgs.nixlore.dev>
In-Reply-To: <544857@nixpkgs.nixlore.dev>
References: <544857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544857#issuecomment-5076212929
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think this is a niri-specific (or xwayland-satellite, perhaps) issue. I found some [advice](https://niri-wm.github.io/niri/Application-Issues.html#ghidra) that may be relevant. Does running `_JAVA_AWT_WM_NONREPARENTING=1 maptool` fix it for you?
