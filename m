From: "rogervn" <rogervn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains-mono: Failure on dependency with python313Packages.picosvg
Date: Sat, 28 Feb 2026 19:13:24 +0000
Message-ID: <493679.c3977606597@nixpkgs.nixlore.dev>
In-Reply-To: <493679@nixpkgs.nixlore.dev>
References: <493679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493679#issuecomment-3977606597
X-GitHub-Login: rogervn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also affected by this. Just for me to understand, how does a broken test gets pushed into production? I expected tests to be the one thing that block the push?

Also I've seen many places explaining but still am having a rough time trying to understand why the PR with the fix is blocked on nixos-unstable whilst it did pass to nixpkgs-unstable a while back. I can see status.nixos.org showing nixos-unstable is 4 days late and on hydra I can see a [huge list of eval errors](https://hydra.nixos.org/jobset/nixos/unstable/evals?checkout=f6cfb3319d86f86b760a00bf4ae0be91ce447) whilst 3 on the last 4 days, including the one that's actually pushed. How can I find the issues on the jobs after the one that's actually merged (2fc6539b481e).
