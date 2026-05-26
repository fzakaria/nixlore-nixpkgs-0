From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_jitterentropy-rngd:_fix_systemd_service_to_allo?= =?utf-8?q?w_mlock_and_restict_ml=E2=80=A6?=
Date: Tue, 26 May 2026 09:39:45 +0000
Message-ID: <523359.c4542944575@nixpkgs.nixlore.dev>
In-Reply-To: <523359@nixpkgs.nixlore.dev>
References: <523359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523359#issuecomment-4542944575
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I forgot to add this option together with the option flags. There you can define the amount of locked memory, but systemd does not get to know this value.
