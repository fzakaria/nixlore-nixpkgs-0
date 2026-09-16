From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: init at 0.1.5-rc.1
Date: Wed, 16 Sep 2026 17:08:36 +0000
Message-ID: <561946.c5701447837@nixpkgs.nixlore.dev>
In-Reply-To: <561946@nixpkgs.nixlore.dev>
References: <561946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561946#issuecomment-5701447837
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, are you still seeing hash differences? I updated https://github.com/NixOS/nixpkgs/pull/554081 stealing your testing changes and the platform addition of aarch64.

I got the package to build on my x86-64 and arm64 NixOS machines without using per-arch hashes, which I think is the only meaningful difference left (sans branching points)
