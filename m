From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: fix UB causing SIGTRAP on aarch64-darwin MPS
Date: Mon, 23 Feb 2026 00:15:24 +0000
Message-ID: <489817.c3941976028@nixpkgs.nixlore.dev>
In-Reply-To: <489817@nixpkgs.nixlore.dev>
References: <489817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489817#issuecomment-3941976028
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification. Let's `fetchpatch` the change that is not part of 2.10.0 in https://github.com/NixOS/nixpkgs/pull/484881.
Speaking of the bump, I finally unblocked it. It needs more testing, but I'm confident that we can merge it in the next few days.
