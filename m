From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.1.1_=E2=86=92_7.2.0?=
Date: Wed, 28 Jan 2026 00:28:39 +0000
Message-ID: <484525.c3808262804@nixpkgs.nixlore.dev>
In-Reply-To: <484525@nixpkgs.nixlore.dev>
References: <484525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484525#issuecomment-3808262804
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be able to quick fix the gfx1151 problems by backporting one of:

- https://github.com/ROCm/rocm-systems/pull/2324
- https://github.com/ROCm/rocm-systems/pull/1807

A bit hard to follow what's wrong / what's been fixed on AMD's PRs and issue trackers here and I don't have a gfx1151 box to test on which is inconvenient :/

If anyone is able to confirm whether backporting one/both of those resolves the gfx1151 issues I'd appreciate it!
