From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: fix UB causing SIGTRAP on aarch64-darwin MPS
Date: Mon, 23 Feb 2026 22:23:24 +0000
Message-ID: <489817.c3947674165@nixpkgs.nixlore.dev>
In-Reply-To: <489817@nixpkgs.nixlore.dev>
References: <489817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489817#issuecomment-3947674165
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported https://github.com/pytorch/pytorch/pull/175315 as part of https://github.com/NixOS/nixpkgs/pull/484881, so we should be able to close this one.
