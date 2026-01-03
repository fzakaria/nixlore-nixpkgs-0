From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Sat, 03 Jan 2026 17:20:32 +0000
Message-ID: <436966.c3707217692@nixpkgs.nixlore.dev>
In-Reply-To: <436966@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#issuecomment-3707217692
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like #461957 has been merged, so this PR should probably be closed. An update to 0.2.11 could be pursued, though it seems the only relevant change is that some old chips don't have a CPUID record for topology, which would then require the user to pass the `--force` flag to allow the test to run.
