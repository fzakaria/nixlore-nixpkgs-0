From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.3.0 -> 2.4.1
Date: Mon, 07 Sep 2026 21:57:03 +0000
Message-ID: <560668.c5575992714@nixpkgs.nixlore.dev>
In-Reply-To: <560668@nixpkgs.nixlore.dev>
References: <560668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560668#issuecomment-5575992714
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like 2.4.1 won't be long: https://git.deuxfleurs.fr/Deuxfleurs/garage/pulls/1533

So i kinda would just wait on that to resolve the issue. Reason being that this isn't a new regression but has been a problem for months now and i really try to avoid adding patches to stuff.

My approach would be:

If this PR is merged before 2.4.1 happens that's in my opion (as far as a i'm currently aware) fine (no new regressions) and if 2.4.1 happens before the merge i'll rebase this PR and that's also okay.
