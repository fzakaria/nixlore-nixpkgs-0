From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 30 Nov 2025 14:30:04 +0000
Message-ID: <456481.c3592603088@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#issuecomment-3592603088
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [current CI error](https://github.com/NixOS/nixpkgs/actions/runs/19799263205/job/56724231090) (`Error: ENOENT: no such file or directory, open '456481/teams.json'`) only occurs because CI for this PR is still running the code from the base branch, which doesn't include generation of the `teams.json`.
