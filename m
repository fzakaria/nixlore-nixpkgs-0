From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 02:16:05 +0000
Message-ID: <540082.c7180629145@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7180629145
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/f8bff8e142256b92dc6d8c56ebd5c38d45ea4474..b29399d9b5e5320ab5a0f7d1dd01ce3bdffc9583
- update `freqtrade` and its local dependency `client` from `2026.6` to `2026.10`
- workaround pip can only meet one version per package when resolving dependencies with `dedupedDeps` and `ccxt.pinnedDeps`
- add `meta.changelog` for `freqtrade`
- update its local dep `frequi` from `3.1.0` to `3.2.1`
- update its local dep `technical` from `1.6.0` to `1.7.0`
