From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Mon, 08 Sep 2025 18:08:52 +0000
Message-ID: <440684.c3267366722@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3267366722
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, [that patch](https://github.com/acid-bong/nixpkgs/commit/ce78aedd153021070b475218dbedd1faf59c2153) either is not enough or introduces new bugs: `checkPhase` now fails
https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/17559767374/job/49872964728#step:4:461
