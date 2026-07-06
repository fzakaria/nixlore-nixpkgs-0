From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {redis,valkey}: move tests to passthru; valkey: disable flaky tests
Date: Mon, 06 Jul 2026 15:57:23 +0000
Message-ID: <538982.r4637577055@nixpkgs.nixlore.dev>
In-Reply-To: <538982@nixpkgs.nixlore.dev>
References: <538982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538982#pullrequestreview-4637577055
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We've discussed this together and came to the conclusion that this is probably the best solution in this case for now.

Build Times
Here are the comparisons of the build times of `redis` and `valkey` on both `x86_64-linux` (tested) and `x86_64-darwin` (untested).

- `redis`
  - `x86_64-darwin`: https://hydra.nixos.org/job/nixpkgs/unstable/redis.x86_64-darwin#tabs-charts
  - `x86_64-linux`: https://hydra.nixos.org/job/nixpkgs/unstable/redis.x86_64-linux#tabs-charts

- `valkey`
  - `x86_64-darwin`: https://hydra.nixos.org/job/nixpkgs/unstable/valkey.x86_64-darwin#tabs-charts
  - `x86_64-linux`: https://hydra.nixos.org/job/nixpkgs/unstable/valkey.x86_64-linux#tabs-charts

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
