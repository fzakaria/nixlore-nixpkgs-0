From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: noti (aarch64-darwin)
Date: Sat, 11 Jul 2026 19:13:44 +0000
Message-ID: <540408.c4948425418@nixpkgs.nixlore.dev>
In-Reply-To: <540408@nixpkgs.nixlore.dev>
References: <540408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540408#issuecomment-4948425418
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like these are all related -- having come up in the last few days on darwin.

Searching for `clang: error: linker command failed with exit code 133`:

- https://github.com/NixOS/nixpkgs/issues/540260
- https://github.com/NixOS/nixpkgs/issues/540303
- https://github.com/NixOS/nixpkgs/issues/540426
- https://github.com/NixOS/nixpkgs/issues/540657
- https://github.com/NixOS/nixpkgs/issues/540450

I imagine these will be fixed together, hopefully this helps ensure they are all closed once a fix is available.
