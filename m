From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.victron-ble{,-ha-parser}: init at 0.9.3 & 0.4.10
Date: Mon, 16 Feb 2026 19:27:11 +0000
Message-ID: <491110.c3910217783@nixpkgs.nixlore.dev>
In-Reply-To: <491110@nixpkgs.nixlore.dev>
References: <491110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491110#issuecomment-3910217783
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bumble` tests fail on Darwin because the sandbox blocks localhost socket binding (`PermissionError: [Errno 1] operation not permitted` on `::1`). Adding `__darwinAllowLocalNetworking = true` to the derivation should fix it.
