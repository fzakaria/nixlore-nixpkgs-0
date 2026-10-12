From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 16:24:26 +0000
Message-ID: <565611.c6128282554@nixpkgs.nixlore.dev>
In-Reply-To: <565611@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#issuecomment-6128282554
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I addressed your request: `libcvextern.so` is now built from source in the new `emgucv` package, rather than using the vendored binary. `nixpkgs-review` now passes on both x86_64-linux and aarch64-linux. When you have a moment, could you take another look? I am happy to make any further changes.
