From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 02:32:33 +0000
Message-ID: <540082.c7180898872@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7180898872
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/b29399d9b5e5320ab5a0f7d1dd01ce3bdffc9583..40281550f784f3585cb37b8be40e8b6320f6ef5e
- fix eval error due to `python3Packages.{orjson,cryptography}` are not included in `ccxt.pinnedDeps`
