From: "3j14" <3j14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Tue, 21 Jul 2026 21:52:17 +0000
Message-ID: <533880.c5039407589@nixpkgs.nixlore.dev>
In-Reply-To: <533880@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#issuecomment-5039407589
X-GitHub-Login: 3j14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the package to [1.9.1](https://github.com/jorio/gitfourchette/releases/tag/v1.9.1), the latest upstream release. I had to fix a few new failing tests that use a bash script with a shebang `#!/usr/bin/env bash` inlined in some python code. The rest is as it was before.
