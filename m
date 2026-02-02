From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: element-desktop
Date: Mon, 02 Feb 2026 12:49:47 +0000
Message-ID: <485589.c3834933507@nixpkgs.nixlore.dev>
In-Reply-To: <485589@nixpkgs.nixlore.dev>
References: <485589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485589#issuecomment-3834933507
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please test the proposed fix in: https://github.com/NixOS/nixpkgs/pull/486275

With `flakes` enabled:
```
nix build github:nixos/nixpkgs/refs/pull/486275/head#element-desktop
```
