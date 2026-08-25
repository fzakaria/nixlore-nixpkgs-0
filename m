From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.auditok: migrate to pyproject; use finalAttrs
Date: Tue, 25 Aug 2026 10:46:44 +0000
Message-ID: <527605.c5409274196@nixpkgs.nixlore.dev>
In-Reply-To: <527605@nixpkgs.nixlore.dev>
References: <527605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527605#issuecomment-5409274196
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ffsubsync` is still consumes it as deps, we might as well keep it. Also if we wanna merge this i would suggest removing the bump, since it will break `ffsubsync` at runtime (the only consumer).
