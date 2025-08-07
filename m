From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python-updates] fixup! python3Packages.youseedee: 0.6.0 -> 0.7.0
Date: Thu, 07 Aug 2025 12:36:19 +0000
Message-ID: <431737.c3164004515@nixpkgs.nixlore.dev>
In-Reply-To: <431737@nixpkgs.nixlore.dev>
References: <431737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431737#issuecomment-3164004515
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, it looks like `_up_to_date()` is sort of problematic since it will always return False with the Nix store (mtime should be 0, right?). Maybe we don't need to care since users wouldn't call it and `ensure_files` won't with our patch.
