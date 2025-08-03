From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: fix 16 KB page size on ARM systems
Date: Sun, 03 Aug 2025 15:07:35 +0000
Message-ID: <426090.c3148484523@nixpkgs.nixlore.dev>
In-Reply-To: <426090@nixpkgs.nixlore.dev>
References: <426090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426090#issuecomment-3148484523
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should ideally match our `jemalloc` package’s configuration:

https://github.com/NixOS/nixpkgs/blob/4770c4695bd549094917c69326660fda23c7c488/pkgs/development/libraries/jemalloc/default.nix#L71-L81

But this is an improvement, thank you.
