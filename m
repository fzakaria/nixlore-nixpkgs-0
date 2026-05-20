From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit: config and rules fail on Linux kernel >=6.19
Date: Wed, 20 May 2026 10:56:15 +0000
Message-ID: <513202.c4497634377@nixpkgs.nixlore.dev>
In-Reply-To: <513202@nixpkgs.nixlore.dev>
References: <513202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513202#issuecomment-4497634377
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check after https://github.com/NixOS/nixpkgs/pull/519542 ? That added support up to 7.0 kernels, and the VM test passed against 7.0 too. This will take a while to arrive in channels, but has been backported to all branches.
