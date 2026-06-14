From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logsonic: init at 1.4.0
Date: Sun, 14 Jun 2026 20:57:16 +0000
Message-ID: <526824.r4493570013@nixpkgs.nixlore.dev>
In-Reply-To: <526824@nixpkgs.nixlore.dev>
References: <526824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526824#pullrequestreview-4493570013
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on all but `aarch64-darwin`, and no report apparently since my `nixpkgs-review-gha` is broken, sorry for that. But the failure seems to do with some darwin sandbox gotchas, so I will just count that as a win. We could even set `doCheck = !stdenv.hostPlatform.isLinux` if you want.

https://github.com/dtomvan/nixpkgs-review-gha/actions/runs/27509876176/job/81307912084#step:6:678

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
