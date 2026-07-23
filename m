From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] perlPackages.NetDNS: 1.48 -> 1.56
Date: Thu, 23 Jul 2026 17:35:43 +0000
Message-ID: <544862.r4766643236@nixpkgs.nixlore.dev>
In-Reply-To: <544862@nixpkgs.nixlore.dev>
References: <544862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544862#pullrequestreview-4766643236
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The backport matches #544801 and applies cleanly to the current `release-26.05`.

Verified on x86_64-linux with `nixpkgs-review`; all 3,146 upstream tests pass. The command-injection payload is blocked and the deep compression chain is rejected.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
