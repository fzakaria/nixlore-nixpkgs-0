From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 01:23:35 +0000
Message-ID: <540082.c7179727420@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7179727420
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/be9e989dc0b44c40a14129ce111a1d746b99b5e8..e7b768c8a0d5f49fe01942fa4b0677aabc52564d
- update `python3Packages.ta-lib` from `0.7.1` to `0.8.3`
- prevent its [`setup.py`](https://github.com/TA-Lib/ta-lib-python/blob/b273aa93a97cd027c7b6dc26e50f689400e06667/setup.py#L129) downloading `ta-lib` and compile it with `cmake` for reducing closure size: https://github.com/TA-Lib/ta-lib-python/pull/772 since https://github.com/TA-Lib/ta-lib-python/releases/tag/v0.8.3
- replace `meta.homepage` with its github pages
- add `meta.changelog`
