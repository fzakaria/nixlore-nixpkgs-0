From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.adbutils: init at 2.12.0
Date: Sat, 30 May 2026 10:33:47 +0000
Message-ID: <525635.c4582548627@nixpkgs.nixlore.dev>
In-Reply-To: <525635@nixpkgs.nixlore.dev>
References: <525635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525635#issuecomment-4582548627
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building on my x64 Mac and it succeeded. Is it possible this is a stale result?

The package itself builds, but the provided tests fail. This is because the bind to port 7305 fails (operation not permitted). This might be macos specific. You can try to investigate this, maybe open a issue upstream or simply disable the tests for darwin.
