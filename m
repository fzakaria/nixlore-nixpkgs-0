From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micromamba: simplify by copying executable from mamba-cpp
Date: Sun, 30 Nov 2025 22:25:35 +0000
Message-ID: <465610.c3593660224@nixpkgs.nixlore.dev>
In-Reply-To: <465610@nixpkgs.nixlore.dev>
References: <465610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465610#issuecomment-3593660224
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maresb [that job](https://hydra.nixos.org/build/315302007#tabs-buildinputs) shows 2d293cbfa5a793b4c50d17c05ef9e385b90edf6c as the nixpkgs input. the merge commit for this PR is cbdcce5d6706f6415e2834c5345b54d916e37388, which, just looking at `git log 2d293cbfa5`, doesn't seem to be present at that point in history.

that job says "This build 2025-11-30 16:40:15" as well (i.e. 6 hours ago -- UTC): so i think we would expect it to have failed. but yeah, if you're interested in tracking it the next job should pass!
