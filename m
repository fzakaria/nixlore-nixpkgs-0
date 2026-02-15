From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Sun, 15 Feb 2026 19:23:20 +0000
Message-ID: <487987.c3905041552@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3905041552
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed this when putting out #490322. That is, `vllm` is already unpinned. Additionally, I opened #490590 to expose `amdsmi` as a python module - once that goes in you should simply be able to add `amdsmi` to `dependencies` instead.
