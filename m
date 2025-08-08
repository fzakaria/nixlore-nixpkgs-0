From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/open-webui: try to fix the database readonly issue
Date: Fri, 08 Aug 2025 13:23:48 +0000
Message-ID: <431395.c3167897698@nixpkgs.nixlore.dev>
In-Reply-To: <431395@nixpkgs.nixlore.dev>
References: <431395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431395#issuecomment-3167897698
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I unfortunately also have no idea why this change suddenly seems to work.

When testing this PR, I noticed, new data (databases, etc.) would be saved and written under `/var/lib/open-webui/data` (as per DATA_DIR). This prompted me to test the behaviour with upgrading as well. And lo and behold, it worked.

https://github.com/NixOS/nixpkgs/issues/430433#issuecomment-3148711073 mentions, that it was just to match [upstream defaults](https://docs.openwebui.com/getting-started/env-configuration#directories).

Happy to test anything if wanted. 👍
