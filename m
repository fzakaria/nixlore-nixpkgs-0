From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Fri, 21 Nov 2025 13:43:19 +0000
Message-ID: <463615.c3563086839@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3563086839
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried installing some CJK fonts to your system? https://nixos.wiki/wiki/Fonts

I have tried installing and configuring `fontconfig` around the `noto cjk serif` and `sans` packages and had no change in outcome even when setting the CJK fonts to be preferred in `fontconfig`. They wouldn't even display on Chrome's font page for selection, despite `fontconfig` displaying one of the CJK fonts as the one it would select and render for the Japanese language.

That upstream bug seems like it could be the key and I was leaning towards an upstream issue when I looked at the commit history. If that's the case though, wouldn't you be affected by the issue as well?
