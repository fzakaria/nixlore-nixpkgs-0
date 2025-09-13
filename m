From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Sat, 13 Sep 2025 10:06:32 +0000
Message-ID: <442505.c3288006616@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3288006616
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/issues/9966

Seems like we can fix this by setting `CI=true`. Not sure if we want to do this for every derivation, or just the cases where it's needed.

It could cause unexpected build changes I think.

Perhaps changing any occurrence of `pnpm prune` to `CI=true pnpm prune` would be good enough
