From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_cups_2.4.15_=E2=86=92_2.4.16?=
Date: Wed, 31 Dec 2025 11:47:42 +0000
Message-ID: <473491.c3702049261@nixpkgs.nixlore.dev>
In-Reply-To: <473491@nixpkgs.nixlore.dev>
References: <473491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473491#issuecomment-3702049261
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And also:
* https://github.com/nixos/nixpkgs/pull/475079

Since a simple override of `cups` would cause a lot of local rebuilding, as a workaround you can depend on older `nixos-25.11`, c8cfcd6ccd422e41cc631a0b73ed4d5a925c393d – the most recent one without the faulty CUPS 2.4.15 according to https://releases.nixos.org/?prefix=nixos/25.11/.
