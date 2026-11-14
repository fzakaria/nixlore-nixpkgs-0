From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.55.0 -> 1.57.0
Date: Sat, 14 Nov 2026 01:04:41 +0000
Message-ID: <578652.r5900254825@nixpkgs.nixlore.dev>
In-Reply-To: <578652@nixpkgs.nixlore.dev>
References: <578652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578652#pullrequestreview-5900254825
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs a rebase onto `master` for #585196 (`aws-lc`), which also fixes the build failure. Tested merged on `x86_64-linux` and both `goose-cli` and `goose-desktop` build and pass smoke tests (tiny nit: PR body still says `1.56.0`).
