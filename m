From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: [Regression] Update stable to systemd v260.5 and unstable to v291.3
Date: Fri, 25 Sep 2026 05:42:25 +0000
Message-ID: <566659.c5827443948@nixpkgs.nixlore.dev>
In-Reply-To: <566659@nixpkgs.nixlore.dev>
References: <566659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566659#issuecomment-5827443948
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not actionable i believe, we already merged https://github.com/NixOS/nixpkgs/pull/565130 (unstable, currently in staging) and https://github.com/NixOS/nixpkgs/pull/563830 (stable, waiting for next cycle). Stable currently has a somewhat hacky patch to fix this temporarily while waiting for the next staging cycle (https://github.com/NixOS/nixpkgs/pull/565140).
