From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eden: ui theming does not work
Date: Sat, 07 Mar 2026 17:51:41 +0000
Message-ID: <494154.c4017017844@nixpkgs.nixlore.dev>
In-Reply-To: <494154@nixpkgs.nixlore.dev>
References: <494154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494154#issuecomment-4017017844
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving the conversation from #495267 over to this ticket. Over there it was noted that theming already works on some installations with the eden package being unchanged. @JohnRTitor suggested setting `qt.enable = true`, to which I'm now responding.

Setting `qt.enable = true` is already set by `plasma6.enable` so it doesn't change anything in my case. Using `qt.platformTheme = "qt5ct";` however does enable theming in eden. However, using `qt.platformTheme = "kde";` the theming doesn't work, though I would have expected this to be the more correct choice for a system running plasma.
