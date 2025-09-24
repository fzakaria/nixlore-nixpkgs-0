From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 24 Sep 2025 16:06:10 +0000
Message-ID: <444721.c3329694094@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3329694094
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That PR is not backwards‐incompatible, so it can be backported, right?

i would say no, the same reasoning may get applied - which was applied to a similar change in the same files (adding CPE to mkDerivation): https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3312693362

the current discussion is about 1% of additional memory usage during evaluation
