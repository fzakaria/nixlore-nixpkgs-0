From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zizmor: 1.15.2 -> 1.16.1
Date: Wed, 29 Oct 2025 14:52:24 +0000
Message-ID: <455276.r3394041001@nixpkgs.nixlore.dev>
In-Reply-To: <455276@nixpkgs.nixlore.dev>
References: <455276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455276#pullrequestreview-3394041001
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for update, LGTM again 👍
```console
> git checkout 061c55856b29b8b9360e14231a0986c7f85f1130
> /tmp/pr-455276/results/zizmor-x86_64-linux/bin/zizmor .github
🌈 zizmor v1.16.1
 INFO audit: zizmor: 🌈 completed .github/actions/checkout/action.yml
 INFO audit: zizmor: 🌈 completed .github/dependabot.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/backport.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/build.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/check.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/dismissed-review.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/edited.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/eval.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/labels.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/lint.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/merge-group.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/periodic-merge-24h.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/periodic-merge-6h.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/periodic-merge.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/pr.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/review-dismissed.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/reviewers.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/teams.yml
 INFO audit: zizmor: 🌈 completed .github/workflows/test.yml
warning[dependabot-cooldown]: insufficient cooldown in Dependabot updates
 --> .github/dependabot.yml:3:5
  |
3 |   - package-ecosystem: "github-actions"
  |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ missing cooldown configuration
  |
  = note: audit confidence → High
  = note: this finding has an auto-fix

54 findings (53 suppressed, 1 fixable): 0 informational, 0 low, 1 medium, 0 high
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455276`
Commit: `1c274bf581e6dc5b28a0ec33b4e7113e8ddb635c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zizmor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zizmor

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- zizmor

Reviewed-by: kachick <kachick@users.noreply.github.com>
