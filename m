From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.harlequin-postgres: fix build
Date: Mon, 23 Mar 2026 22:01:33 +0000
Message-ID: <502418.r3994958266@nixpkgs.nixlore.dev>
In-Reply-To: <502418@nixpkgs.nixlore.dev>
References: <502418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502418#pullrequestreview-3994958266
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Relaxing tomlkit for harlequin should be fine, the [0.14.0 changelog](https://github.com/python-poetry/tomlkit/blob/0.14.0/CHANGELOG.md#0140---2026-01-13) doesn't state any obvious breaking changes that would be relevant here
- Verified that all of `python3{12,13,14}Packages.harlequin-postgres` and `harlequin` build on `x86_64-linux`
  - See the nixpkgs-review result for build results on other platforms

Thank you!

Reviewed-by: thunze <thunze@users.noreply.github.com>
