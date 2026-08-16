From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: use the -baseline upstream build for older CPUs without AVX2
Date: Sun, 16 Aug 2026 18:28:38 +0000
Message-ID: <547108.c5309002633@nixpkgs.nixlore.dev>
In-Reply-To: <547108@nixpkgs.nixlore.dev>
References: <547108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547108#issuecomment-5309002633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generally do not require avx2 in nixpkgs and to prevent more PRs like #553390 I think this is justified right now and we can eat the potential minor slowdown.
