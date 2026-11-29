From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: switch `CONFIG_CUSE` to a module
Date: Sun, 29 Nov 2026 11:40:16 +0000
Message-ID: <594991.c7255269746@nixpkgs.nixlore.dev>
In-Reply-To: <594991@nixpkgs.nixlore.dev>
References: <594991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594991#issuecomment-7255269746
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing this right now and it takes time to compile the many kernels but the issue of the `configfile` subattribute of the kernel failing in `buildPhase` is now fixed. Maybe that's all that needs to be tested here?
