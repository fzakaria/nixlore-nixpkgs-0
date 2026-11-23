From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slick: init at 2.0.166
Date: Mon, 23 Nov 2026 00:41:01 +0000
Message-ID: <591836.c7088548895@nixpkgs.nixlore.dev>
In-Reply-To: <591836@nixpkgs.nixlore.dev>
References: <591836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591836#issuecomment-7088548895
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux and it builds and runs fine, the ui works too.
On aarch64-darwin checkPhase fails in the nixpkgs-review-gha log, i dont have the hardware to dig into it. looks like the mcp tests need `__darwinAllowLocalNetworking = true` and the darwin only updater tests might be worth skipping. also slick depends on the unfree slack so hydra wont build it.
