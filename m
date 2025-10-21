From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [25.05] openssh: patch CVE-2025-61984 and CVE-2025-61985
Date: Tue, 21 Oct 2025 10:00:59 +0000
Message-ID: <450211.c3425731255@nixpkgs.nixlore.dev>
In-Reply-To: <450211@nixpkgs.nixlore.dev>
References: <450211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450211#issuecomment-3425731255
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not anymore, rebased against latest staging-25.05 and pulled in cherry-picks of #450207 for backport. tests.fetchpatch / tests.fetchpatch2 pass locally; opensshTest is running and should work now that I patched the percent expansion test.
