From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: fails to open via `finder/launchpad`
Date: Sun, 21 Sep 2025 06:49:42 +0000
Message-ID: <436240.c3315547927@nixpkgs.nixlore.dev>
In-Reply-To: <436240@nixpkgs.nixlore.dev>
References: <436240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436240#issuecomment-3315547927
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've run into this, i.e. Apple being Apple. I'm hitting it too.

https://github.com/nix-darwin/nix-darwin/issues/1167
https://hackaday.com/2024/11/01/apple-forces-the-signing-of-applications-in-macos-sequoia-15-1/

Kitty had the same issue and was fixed by https://github.com/NixOS/nixpkgs/pull/352795, presumably the same fix will work here.
