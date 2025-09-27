From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Sat, 27 Sep 2025 08:40:26 +0000
Message-ID: <446331.c3341407329@nixpkgs.nixlore.dev>
In-Reply-To: <446331@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#issuecomment-3341407329
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is with the sandbox on Darwin, which we've [encountered in the last PR](https://github.com/NixOS/nixpkgs/pull/401257#issuecomment-3239826540). I'm running [`nixpkgs-review-gha` again](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/18055716283) with the sandbox off to confirm, and it's ok for [`aarch64-darwin`](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/18055716283/job/51385233196#step:9:36). Should be fine for `x86_64-darwin` as well.
