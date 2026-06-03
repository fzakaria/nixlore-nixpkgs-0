From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_rustical:_0.12.15_=E2=86=92_0.12.17;_add_nix-up?= =?utf-8?q?date-script?=
Date: Wed, 03 Jun 2026 16:03:12 +0000
Message-ID: <527622.c4614357176@nixpkgs.nixlore.dev>
In-Reply-To: <527622@nixpkgs.nixlore.dev>
References: <527622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527622#issuecomment-4614357176
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding  `__darwinAllowLocalNetworking = true;` is probably going to fix the build in a sandboxed environment (shouldn't be required since the darwin builders don't build sandboxed as far as I know). 
Is there a need for the update Script? Usually it's faster if there is not update script set. R-ryantm created the update PR in #525592 just fine.
