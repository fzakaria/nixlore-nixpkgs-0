From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: eddie
Date: Sun, 29 Nov 2026 10:42:55 +0000
Message-ID: <577191.c7254619381@nixpkgs.nixlore.dev>
In-Reply-To: <577191@nixpkgs.nixlore.dev>
References: <577191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577191#issuecomment-7254619381
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was likely caused by a pinned version of PowerShell inside of `roslyn`.
However, closing this now as latest build succeeded: https://hydra.nixos.org/build/355111609
