From: "yunz-dev" <yunz-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunster: 0.9.0 -> 0.14.0
Date: Mon, 22 Sep 2025 17:40:36 +0000
Message-ID: <445285.c3320426373@nixpkgs.nixlore.dev>
In-Reply-To: <445285@nixpkgs.nixlore.dev>
References: <445285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445285#issuecomment-3320426373
X-GitHub-Login: yunz-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get the `checkFlags` working for `buildGoModule` to skip bad tests so I overwrote the checkPhase.
Did some testing of the binary on my macbook (aarch64-darwin) and WSL (x86_64-linux) and was working fine.
