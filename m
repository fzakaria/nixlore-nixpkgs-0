From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Sun, 24 May 2026 01:39:34 +0000
Message-ID: <523139.c4527057804@nixpkgs.nixlore.dev>
In-Reply-To: <523139@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#issuecomment-4527057804
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed upstream, see https://github.com/NixOS/nixpkgs/issues/523460#issuecomment-4527056976. We could `fetchpatch` that commit, although ideally we’d just bump the stack.
