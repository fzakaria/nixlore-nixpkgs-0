From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: mark vulnerable
Date: Sat, 30 Aug 2025 00:56:54 +0000
Message-ID: <435067.c3238782021@nixpkgs.nixlore.dev>
In-Reply-To: <435067@nixpkgs.nixlore.dev>
References: <435067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435067#issuecomment-3238782021
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My unstable config is failing to build as well. I tried running nixos-rebuild with --show-trace as per @gepbird https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-3130131808, but this didn't give me anything useful to work with. How can I find the package that is causing the breakage for me? Command output is attached.
[nixos trace.md](https://github.com/user-attachments/files/22055542/nixos.trace.md)

Edit: On the third readthrough I found teamspeak mentioned in line 1000, which also appears in the list of impacted packages above. Is there a more easily understandable way to look for the build dependencies of your installed packages? 

Pinging @lukegb, @atemu
