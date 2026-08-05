From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bundled Windows executables in `node_modules` cause nondeterministic fixed-output hash failures
Date: Wed, 05 Aug 2026 11:43:52 +0000
Message-ID: <549496.c5191289200@nixpkgs.nixlore.dev>
In-Reply-To: <549496@nixpkgs.nixlore.dev>
References: <549496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549496#issuecomment-5191289200
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebuilt `opencode.node-modules` (1.18.13, current version on master) three times on `aarch64-darwin and wasn't able to reproduce this.
