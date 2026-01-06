From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 06 Jan 2026 18:33:25 +0000
Message-ID: <475922.c3715839388@nixpkgs.nixlore.dev>
In-Reply-To: <475922@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#issuecomment-3715839388
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> <formatting changes, tree organization>

Done. Also switched to `fetchpatch2`. Running `nixpkgs-review` produces the same result, with `svgone` failing to build.

> No, the script works fine for me.

In that case I will open an issue. To make the script work on my end I have added that env-var in but there should be no difference in output compared to if you ran it yourself.
