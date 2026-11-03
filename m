From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sane-backends: avoid LD_LIBRARY_PATH fuckery
Date: Tue, 03 Nov 2026 20:41:19 +0000
Message-ID: <582714.r5758939789@nixpkgs.nixlore.dev>
In-Reply-To: <582714@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714#pullrequestreview-5758939789
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this change. The resulting code looks a lot more *sane* than before.

There are more backends that need the new passthru item, like utsushi and epkowa.

I think the change is too risky to fit into 26.11.

Unfortunately I won't be able to test with epkowa before next year, I could only test with airscan.
