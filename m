From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.56.0 -> 1.57.0
Date: Fri, 12 Dec 2025 05:41:29 +0000
Message-ID: <469991.c3645000458@nixpkgs.nixlore.dev>
In-Reply-To: <469991@nixpkgs.nixlore.dev>
References: <469991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469991#issuecomment-3645000458
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Titaniumtown thanks for the effort. I think chrome path changes are related to this change in 1.57:

> Starting with this release, Playwright switches from Chromium, to using [Chrome for Testing](https://developer.chrome.com/blog/chrome-for-testing/) builds. Both headed and headless browsers are subject to this

Considering this change I would prefer to merge update to v1.56 https://github.com/NixOS/nixpkgs/pull/460313 before mergin this PR.

If you could help us debug the failing package https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3638800976 that would speedup the update.
