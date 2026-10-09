From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {maintainers,lib}/upgradeGroups: init
Date: Fri, 09 Oct 2026 21:21:13 +0000
Message-ID: <572185.c6089462430@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185#issuecomment-6089462430
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like that! (Doesn't have to go in this PR; just good to know what directions we think are promising.)

What do you think about moving it to `src.meta`, to get the best no-intervention result for overrides that change `src`? (Example: https://github.com/NixOS/nixpkgs/blob/0235d8d22cc2c88173c6e9eefb860706e3b401bf/pkgs/top-level/all-packages.nix#L6439 — if `rocksdb` got an anonymous update group for some reason, we wouldn't want its versioned variants to inherit it.)
