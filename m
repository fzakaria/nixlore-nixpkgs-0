From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libx11: enable structuredAttrs
Date: Sat, 17 Oct 2026 15:25:02 +0000
Message-ID: <575035.r5558469669@nixpkgs.nixlore.dev>
In-Reply-To: <575035@nixpkgs.nixlore.dev>
References: <575035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575035#pullrequestreview-5558469669
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (070fa7046bbfb2db48259b3ebd1890e5efbdb7d3 at the time of writing):
  - Verified that `libx11{,.passthru.tests}` build on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`
  - Build output differences look harmless on `x86_64-linux` (confirmed your findings)

Reviewed-by: thunze <thunze@users.noreply.github.com>
