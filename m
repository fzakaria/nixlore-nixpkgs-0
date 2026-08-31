From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.4.21.2 -> 0.4.23.1
Date: Mon, 31 Aug 2026 16:52:30 +0000
Message-ID: <558194.c5481570525@nixpkgs.nixlore.dev>
In-Reply-To: <558194@nixpkgs.nixlore.dev>
References: <558194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558194#issuecomment-5481570525
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on aarch Darwin. Here's the build log: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/33415065485/job/99565251448

You can re-run it yourself as a GitHub action with https://github.com/Defelo/nixpkgs-review-gha


Edit: actually it's building fine on x86 Darwin and the build failure on arm looks like a bug in the review gha
