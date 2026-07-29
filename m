From: "dunv" <dunv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Wed, 29 Jul 2026 19:49:34 +0000
Message-ID: <527062.c5122768978@nixpkgs.nixlore.dev>
In-Reply-To: <527062@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#issuecomment-5122768978
X-GitHub-Login: dunv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zocker1999NET ready for another look when you have a moment. Your changelog remark is addressed — `meta.changelog` now points at the upstream GitHub releases page instead of the 404ing marketplace URL, so it resolves correctly. Also bumped to stable `1.36.0` and added an update script. CI is green and @applePrincess has approved (and asked for the two bump commits to be squashed, which is done).
