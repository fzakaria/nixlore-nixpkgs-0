From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Fri, 12 Sep 2025 06:28:53 +0000
Message-ID: <440963.c3283887096@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3283887096
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@glasgow-haskell-omelette Turns out this commit is the key: https://forgejo.ellis.link/continuwuation/continuwuity/commit/bae8192fb3cef6dbe6a14015ab46639df14ee288. `hickory-dns/resolv-conf` calls libc `hostname` directly when we go from from 0.7.1 -> 0.7.4, dropping a dependency on the hostname crate.
