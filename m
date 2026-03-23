From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dazl: fix build
Date: Mon, 23 Mar 2026 19:23:30 +0000
Message-ID: <502422.r3994109610@nixpkgs.nixlore.dev>
In-Reply-To: <502422@nixpkgs.nixlore.dev>
References: <502422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502422#pullrequestreview-3994109610
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{12,13,14}Packages.dazl` build on `x86_64-linux`
  - See the nixpkgs-review result for build results on other platforms
- Verified that `result/bin/dazl version` prints the package version (this is the only available CLI command, apparently)

Thank you!

Reviewed-by: thunze <thunze@users.noreply.github.com>
