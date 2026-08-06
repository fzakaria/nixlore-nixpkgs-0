From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] gjs: 1.88.0 -> 1.88.1
Date: Thu, 06 Aug 2026 18:21:37 +0000
Message-ID: <549704.r4877351054@nixpkgs.nixlore.dev>
In-Reply-To: <549704@nixpkgs.nixlore.dev>
References: <549704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549704#pullrequestreview-4877351054
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
  - Note: A mistakenly added breaking change was reverted in this release. But since upstream doesn't consider this a breaking change, it's probably fine to backport.
- Verified that `gjs` builds on `x86_64-linux`
- Verified basic functionality of the `gjs` binary on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
