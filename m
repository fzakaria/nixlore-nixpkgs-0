From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.1.4_=E2=86=92_1.1.5;_multi-output_d?= =?utf-8?q?erivation?=
Date: Thu, 26 Mar 2026 07:25:34 +0000
Message-ID: <501660.c4132303202@nixpkgs.nixlore.dev>
In-Reply-To: <501660@nixpkgs.nixlore.dev>
References: <501660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501660#issuecomment-4132303202
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed explanations about multiple outputs. However, I observe the following behavior.

Before this PR (at commit 7792c2809aac), running `nix-shell -p nixtamal --run 'LANG=C man nixtamal'` shows the man page.

After this PR (at commit 845fd0d8f12f89bc5ea26e0e4eb4552e01991bf0), the same command prints: “No manual entry for nixtamal”.
