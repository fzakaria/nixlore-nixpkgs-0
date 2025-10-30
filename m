From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: de-dupe maintainers list
Date: Thu, 30 Oct 2025 22:23:37 +0000
Message-ID: <456956.c3470472702@nixpkgs.nixlore.dev>
In-Reply-To: <456956@nixpkgs.nixlore.dev>
References: <456956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456956#issuecomment-3470472702
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC unique is very slow. Not sure this will be okay for check-meta's perf constraints.

Indeed, it's O(n^2). There's a better way with `builtins.groupBy`, but I'm not sure how it will work out in practice.
