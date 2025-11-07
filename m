From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-source.electron_36: remove, electron_36-bin: mark as insecure
Date: Fri, 07 Nov 2025 06:27:40 +0000
Message-ID: <458485.c3500949137@nixpkgs.nixlore.dev>
In-Reply-To: <458485@nixpkgs.nixlore.dev>
References: <458485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458485#issuecomment-3500949137
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm in a bit of a hurry because I don't want to have 4 versions with different toolchain patches each, which gets worsened by Rust 1.90 (#459376).

The release cycles are [planned out](https://www.electronjs.org/docs/latest/tutorial/electron-timelines) and it's predictable when a version becomes EOL, so this is the same every time. You can set yourself a calendar entry for \<X> time before electron_37 goes EOL (2026-Jan-13), to get your packages ready for the next removal. I heard some of the chromium package maintainers have such a (physical) release calendar at home ;)

We can define a minimum announcement time of 7 days for the future though, if that helps.
