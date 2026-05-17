From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.draccus: fix build with python 3.14
Date: Sun, 17 May 2026 10:08:14 +0000
Message-ID: <520954.r4305266248@nixpkgs.nixlore.dev>
In-Reply-To: <520954@nixpkgs.nixlore.dev>
References: <520954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520954#pullrequestreview-4305266248
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you use a `substituteInPlace` in `postPatch` for this one-line patch please?
