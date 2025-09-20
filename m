From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxManualConfig: Handle only y and m in readConfig, plus one minor fix
Date: Sat, 20 Sep 2025 05:04:39 +0000
Message-ID: <444250.c3314573384@nixpkgs.nixlore.dev>
In-Reply-To: <444250@nixpkgs.nixlore.dev>
References: <444250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444250#issuecomment-3314573384
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be no affected users on GitHub. Searches performed:

- [`language:nix /(?-i)config\.CONFIG_/`](https://github.com/search?q=language%3Anix+%2F%28%3F-i%29config%5C.CONFIG_%2F&type=code)
  - https://github.com/chaotic-cx/nyx/blob/main/modules/nixos/hdr.nix which uses `y`. It's also weirdly written but that's beside the point.
- [`language:nix /(?-i)(getValue|isNo) "[A-Z0-9_]+/`](https://github.com/search?q=language%3Anix+%2F%28%3F-i%29%28getValue%7CisNo%29+%22%5BA-Z0-9_%5D%2B%2F&type=code)
  - `isNo` is already broken anyway
