From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Thu, 21 Aug 2025 22:03:39 +0000
Message-ID: <435633.c3212206064@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3212206064
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to try pulling this down and running this since I originally opened - #425065

Note that this build is _very heavy_, because the deps phase fetches several GB of irrelevant binaries (several different JDK versions x several different irrelevant platforms) and will likely take a while. I don't intend to backport this change to 25.05 yet (and even if I do, I won't switch the default WASM runtime in stable).
