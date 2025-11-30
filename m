From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: crashes in libgallium on aarch64-linux
Date: Sun, 30 Nov 2025 15:03:45 +0000
Message-ID: <466417.c3592649495@nixpkgs.nixlore.dev>
In-Reply-To: <466417@nixpkgs.nixlore.dev>
References: <466417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466417#issuecomment-3592649495
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I downgraded mesa, and it indeed seems better.

I still got a crash just now, but the stack trace is missing, maybe this is some other issue: https://crash-stats.mozilla.org/report/index/33250a03-f6b4-421c-9252-664600251130#tab-details

EDIT: yeah, my disk filled up, so I very much suspect that this crash is related to that. (Still not good though that firefox can crash due to full disk...)
