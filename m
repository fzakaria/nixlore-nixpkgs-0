From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.llama-cloud: 0.1.45 -> 1.6.0; upgrade dependents; drop deprecated packages
Date: Sat, 14 Mar 2026 14:41:42 +0000
Message-ID: <499644.r3948914896@nixpkgs.nixlore.dev>
In-Reply-To: <499644@nixpkgs.nixlore.dev>
References: <499644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499644#pullrequestreview-3948914896
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{12,13,14}Packages.llama-cloud` build on `x86_64-linux`
- A bunch of tests are skipped, but I guess that's intended as that also happens in [upstream CI](https://github.com/run-llama/llama-cloud-py/actions/runs/22742166294/job/65957802724)
- Nit: `doCheck = true` is redundant as that's the default for Python packages (i.e., no eval difference)

Thank you!

Reviewed-by: thunze <thunze@users.noreply.github.com>
