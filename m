From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: fix 16 KB page size on ARM systems
Date: Sun, 03 Aug 2025 15:05:44 +0000
Message-ID: <426090.r3082212781@nixpkgs.nixlore.dev>
In-Reply-To: <426090@nixpkgs.nixlore.dev>
References: <426090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426090#pullrequestreview-3082212781
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `rust-jemalloc-sys`, which will handle this using the Nixpkgs packaging of `jemalloc`.
