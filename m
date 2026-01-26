From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 15:29:53 +0000
Message-ID: <483990.c3800205051@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3800205051
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that stack trace is good enough to post. To get debug symbols for qt5 it probably involves something like https://discourse.nixos.org/t/qt-debugging-or-the-frustrating-case-of-the-missing-symbols/ which rebuilds qt5, I wouldn't recommend (and it doesn't seem like having detailed source code location on top of your stack trace would help with the issue)

For qt6 builds the debug symbols are available as `qt6.qtbase.debug`, you can symbolize by using it with `NIX_DEBUG_INFO_DIRS`
