From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martin: fix build with newer gcc
Date: Wed, 18 Nov 2026 10:51:37 +0000
Message-ID: <581447.c6976367600@nixpkgs.nixlore.dev>
In-Reply-To: <581447@nixpkgs.nixlore.dev>
References: <581447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581447#issuecomment-6976367600
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heads up that a rust hook change happened since this PR was opened (#537108), so it needs aws-lc, sqlite and zstd added to buildInputs or else it will fail to build on current master. Rebasing will reproduce it.

Thanks! I'll rebase now.
