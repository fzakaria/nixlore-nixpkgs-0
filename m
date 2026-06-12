From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Fri, 12 Jun 2026 20:47:17 +0000
Message-ID: <511880.c4695325620@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4695325620
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I raised 2 pull requests -- #530899 and #530918 -- as these will help operators to migrate off of `0.15.x` to `0.16.x`.

Regarding the stalwart module, would this be a good time to get rid of all of the backwards compatibility? `0.16.x` will essentially be incompatible with `0.15.x` and force operators to start fresh anyways. Plus this will make maintaining the module easier.

https://github.com/NixOS/nixpkgs/blob/84625eceb7d6b9b341945a0a742a1710cd029281/nixos/modules/services/mail/stalwart.nix#L11-L14
