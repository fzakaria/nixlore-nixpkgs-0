From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport staging-next-26.05] openmpCheckPhaseHook: init
Date: Wed, 08 Jul 2026 08:37:24 +0000
Message-ID: <539501.r4652360151@nixpkgs.nixlore.dev>
In-Reply-To: <539501@nixpkgs.nixlore.dev>
References: <539501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539501#pullrequestreview-4652360151
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

cherry-picks make sense, and i validated the `OMP_NUM_THREADS=1` env var is set for processes running in check phase, as i did with the original PR. Thank you.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
