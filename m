From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] glib-networking: 2.90.0 -> 2.90.1
Date: Thu, 03 Dec 2026 21:27:21 +0000
Message-ID: <596109.r6178882690@nixpkgs.nixlore.dev>
In-Reply-To: <596109@nixpkgs.nixlore.dev>
References: <596109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596109#pullrequestreview-6178882690
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `release-26.11` and `staging-26.11` (88af1c60b9a66c1d417a788ca2dbdd50f133eba5 at the time of writing):
  - Verified that `glib-networking` builds on all 3 major platforms
  - Verified that `glib-networking.tests` build on `x86_64-linux` and `aarch64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
