From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bundled Windows executables in `node_modules` cause nondeterministic fixed-output hash failures
Date: Wed, 05 Aug 2026 12:20:10 +0000
Message-ID: <549496.c5191636193@nixpkgs.nixlore.dev>
In-Reply-To: <549496@nixpkgs.nixlore.dev>
References: <549496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549496#issuecomment-5191636193
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just rebuilt `opencode.node-modules` (1.18.13, current version on master) three times on `aarch64-darwin and wasn't able to reproduce this.

It will not happen on regular non-managed macOS.

It's happens with _**a managed macOS with a corporate security endpoint service**_ being enforced on the system.
