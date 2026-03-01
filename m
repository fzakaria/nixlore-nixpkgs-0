From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: compile rpy files in the build phase
Date: Sun, 01 Mar 2026 10:07:51 +0000
Message-ID: <490290.r3871830738@nixpkgs.nixlore.dev>
In-Reply-To: <490290@nixpkgs.nixlore.dev>
References: <490290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490290#pullrequestreview-3871830738
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The worry that I have about this package is this comment here: https://github.com/NixOS/nixpkgs/pull/490290#issuecomment-3938887325 about a memory leak, but if it's impossible to bisect then I wouldn't bother it in this pr. It would be good to create an issue for that upstream to the katawa-shoujo-re-engineered repo so that way people are aware of a memory leak. Everything else looks good.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
