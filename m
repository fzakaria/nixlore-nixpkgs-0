From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernel updates for 2025-08-28
Date: Tue, 09 Sep 2025 08:58:03 +0000
Message-ID: <437955.c3269617054@nixpkgs.nixlore.dev>
In-Reply-To: <437955@nixpkgs.nixlore.dev>
References: <437955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437955#issuecomment-3269617054
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i’ve run into similar hangs with [servo](https://github.com/servo/servo) today. i believe it’s a regression introduced in [linux 1f02f2044bda1db1fd995bc35961ab075fa7b5a2](https://web.git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=1f02f2044bda1db1fd995bc35961ab075fa7b5a2) and fixed in [linux aa5fc4362fac9351557eb27c745579159a2e4520](https://web.git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=aa5fc4362fac9351557eb27c745579159a2e4520). [linux 6.16.4](https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.16.4) has both the regressing commit and the fix, but [linux 6.12.44](https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.12.44) has only the regressing commit.
