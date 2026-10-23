From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rr: 5.9.0 -> 5.10.0
Date: Fri, 23 Oct 2026 12:10:46 +0000
Message-ID: <577068.c6364561200@nixpkgs.nixlore.dev>
In-Reply-To: <577068@nixpkgs.nixlore.dev>
References: <577068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577068#issuecomment-6364561200
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New test dep on jq?

Good catch! `jq` is new in 5.10 but other deps were also missing. The derivation sets `doCheck=false`, so this wasn't noticed before. I fixed the test packaging issues and added some context on `doCheck=false`.
