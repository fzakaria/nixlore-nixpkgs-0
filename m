From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] segger-jlink: drop
Date: Sat, 11 Oct 2025 20:59:16 +0000
Message-ID: <447868.c3393654691@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868#issuecomment-3393654691
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see that in the previous PR someone mentioned:

> Also, re: headless versions - even the core JLinkExe needs QT4 to display a license prompt window.

So maybe it won’t be trivial to add the CLI tools, in which case this PR as‐is seems like the best way forward.
