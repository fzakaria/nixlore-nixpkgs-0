From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvirt: Prevent future update script mistakes
Date: Mon, 08 Jun 2026 22:54:58 +0000
Message-ID: <529606.c4654280830@nixpkgs.nixlore.dev>
In-Reply-To: <529606@nixpkgs.nixlore.dev>
References: <529606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529606#issuecomment-4654280830
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The `owners` job failed for this reason:](https://github.com/NixOS/nixpkgs/actions/runs/27156193195/job/80159646846?pr=529606)

<blockquote><pre>The job has exceeded the maximum execution time of 5m0s</pre></blockquote>

I don’t think that that error was caused by any of the changes from this pull request. I think that that error was just an intermittent error from GitHub.

Based on [this advice](https://discourse.nixos.org/t/is-there-any-way-to-rerun-the-github-actions-eval-for-a-pull-request/76244/2?u=jasonyundt), I’m going to try to close, and then reopen the pull request. Hopefully, that will rerun the GitHub Actions checks for this pull request.
