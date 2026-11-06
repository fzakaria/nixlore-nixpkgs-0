From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_LibreSSL:_4.2.1_=E2=86=92_4.2.3;_4.3.2_?= =?utf-8?q?=E2=86=92_4.3.4,_add_4.4.0?=
Date: Fri, 06 Nov 2026 20:47:22 +0000
Message-ID: <583345.r5806761461@nixpkgs.nixlore.dev>
In-Reply-To: <583345@nixpkgs.nixlore.dev>
References: <583345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583345#pullrequestreview-5806761461
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

after rebasing on latest staging-next, built all three versions on our three major platforms. on x86_64-linux, also built a some of the direct dependents (mostly identified with `rg libressl,`), where everything seems fine. upstream changelogs and diffs for the patch releases look reasonable enough. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
