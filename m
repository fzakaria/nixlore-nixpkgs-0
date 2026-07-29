From: "RizRiyz" <RizRiyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luvus: init at 0.11.0
Date: Wed, 29 Jul 2026 03:19:06 +0000
Message-ID: <546545.c5112396936@nixpkgs.nixlore.dev>
In-Reply-To: <546545@nixpkgs.nixlore.dev>
References: <546545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545#issuecomment-5112396936
X-GitHub-Login: RizRiyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coolcuber thanks for the pointer, and yes — I used Claude Code (Claude Opus 4.8) to help write the `package.nix`. I've updated the PR to follow the Automation/AI policy:

- The `bohay: init at 0.9.5` commit now carries an `Assisted-by: Claude Code (Claude Opus 4.8)` trailer.
- The `maintainers: add rizriyz` commit was written by me without agent assistance, so it has no trailer.
- I've added an AI-assistance disclosure to the PR description, disclosed separately from the commits as the policy requires.

I'm the upstream author and the listed maintainer here; I've manually reviewed the derivation and built it locally on aarch64-darwin (`nix-build -A bohay` succeeds and the binary runs).
