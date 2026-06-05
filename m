From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.generated: set for script-created package sets
Date: Fri, 05 Jun 2026 08:46:05 +0000
Message-ID: <528290.c4629727489@nixpkgs.nixlore.dev>
In-Reply-To: <528290@nixpkgs.nixlore.dev>
References: <528290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528290#issuecomment-4629727489
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a fairly complete diff to do this only for actual packages that were generated. On my phone right now but I'll make a note to share it later today.

For me the motivation is NixOS/rfcs#180, because we don't want to give warnings for maintainerless leaf packages if they're generated.
