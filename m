From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: reference most attributes from `finalAttrs` and make them overridable with `<pkg>.overrideAttrs`
Date: Thu, 10 Dec 2026 09:23:59 +0000
Message-ID: <464474.r6277021005@nixpkgs.nixlore.dev>
In-Reply-To: <464474@nixpkgs.nixlore.dev>
References: <464474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464474#pullrequestreview-6277021005
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks like the sort of change that would really benefit from adding some tests under `tests.fetchurl`. That'd also make it much easier to review, as it'd be easier to see what the problem is that this PR is trying to solve.
