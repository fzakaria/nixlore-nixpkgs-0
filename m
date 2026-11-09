From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: vscode: fix ripgrep path for newer versions
Date: Mon, 09 Nov 2026 18:41:04 +0000
Message-ID: <585147.c6748319706@nixpkgs.nixlore.dev>
In-Reply-To: <585147@nixpkgs.nixlore.dev>
References: <585147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585147#issuecomment-6748319706
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you prefer this approach, or would you rather keep the ripgrep fix and the VS Code version update in separate PRs?

The two should not be combined as they're so different.

First, understand why your previous change broke the build. Then carefully construct a new PR to apply the ripgrep fix.
