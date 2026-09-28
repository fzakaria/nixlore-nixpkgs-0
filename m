From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libslirp: 4.9.3 -> 4.9.5
Date: Mon, 28 Sep 2026 19:31:59 +0000
Message-ID: <556763.c5877018096@nixpkgs.nixlore.dev>
In-Reply-To: <556763@nixpkgs.nixlore.dev>
References: <556763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556763#issuecomment-5877018096
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.freedesktop.org/slirp/libslirp/-/blob/v4.9.5/CHANGELOG.md
diff: https://gitlab.freedesktop.org/slirp/libslirp/-/compare/v4.9.3...v4.9.5

Changes seem fine to me. `qemu_full` build failure is unrelated to this PR. It builds fine with 00588fd9037c0f7550f9346ce697010c3cd98b77 cherry-picked on top of the changes.

@NixOS/nixpkgs-merge-bot merge
