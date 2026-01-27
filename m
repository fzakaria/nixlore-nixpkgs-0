From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: universal-android-debloater: Crash in wgpu-core
Date: Tue, 27 Jan 2026 13:05:40 +0000
Message-ID: <484118.c3805122099@nixpkgs.nixlore.dev>
In-Reply-To: <484118@nixpkgs.nixlore.dev>
References: <484118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484118#issuecomment-3805122099
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The term "vendor" has no meaning in this context.

I used that term because the backtrace contains paths with the word "vendor" in them.

> Could you try to run `nix run -f. universal-android-debloater` when inside `nixpkgs` in the latest branch `master`?

The version from the master branch works fine and outputs the expected `/build/universal-android-debloater-1.2.0-vendor` path in the warning about XSETTINGS.

So the issue affects specifically nixos-unstable.
