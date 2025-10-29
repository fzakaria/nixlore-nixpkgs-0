From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zizmor: 1.15.2 -> 1.16.1
Date: Wed, 29 Oct 2025 12:18:36 +0000
Message-ID: <455276.r3392911708@nixpkgs.nixlore.dev>
In-Reply-To: <455276@nixpkgs.nixlore.dev>
References: <455276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455276#pullrequestreview-3392911708
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Remaining on version 1.16.0 is not a merging blocker as noted. However, nixpkgs has merged commit 8e19f0f934f0e27342ddfef4eae4484647885f0f since this PR was opened.
So, I am unsure if rebasing to the master branch to check the latest CI results is required.

If I can only consider use of this package, the changes LGTM.

---

```console
> git checkout 0f6252ba15ed6726ebb1adeb8d3084f7c9c89613
> /tmp/pr-455276/results/zizmor-x86_64-linux/bin/zizmor ./.github/workflows/
🌈 zizmor v1.16.0
 INFO audit: zizmor: 🌈 completed ./.github/workflows/backport.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/build.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/check.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/dismissed-review.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/edited.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/eval.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/labels.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/lint.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/merge-group.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/periodic-merge-24h.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/periodic-merge-6h.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/periodic-merge.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/pr.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/review-dismissed.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/reviewers.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/teams.yml
 INFO audit: zizmor: 🌈 completed ./.github/workflows/test.yml
No findings to report. Good job! (53 suppressed)
```

Reviewed-by: kachick <kachick@users.noreply.github.com>
