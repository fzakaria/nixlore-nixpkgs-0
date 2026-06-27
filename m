From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: logseq
Date: Sat, 27 Jun 2026 13:39:51 +0000
Message-ID: <535206.c4817989902@nixpkgs.nixlore.dev>
In-Reply-To: <535206@nixpkgs.nixlore.dev>
References: <535206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535206#issuecomment-4817989902
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this isn't the first time I've run into build issues with Logseq (or Electron-related dependencies) on Nixpkgs, I eventually decided to stop relying on the native package and instead created an AppImage-based overlay for my own setup.

The overlay is available here:

* https://github.com/darkone-linux/darkone-nixos-framework/commit/85861f7fc026a82bda847d90e82ec5fc97b466b3

It's obviously more of a workaround than a proper fix, but it has proven to be much more reliable for me than dealing with recurring Electron build failures.

I thought it might be worth mentioning in case it helps others affected by the same issue.
