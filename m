From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Fri, 24 Oct 2025 19:41:30 +0000
Message-ID: <448456.c3444664487@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3444664487
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give us the good commit of the nixos-unstable channel? Just so I can use DaVinci again. I just want to cut a family video xD Things break when you most need them x-x. Would appreciate, and thanks for your work on bisecting. Also, I can try the good commit on AMD. If the problem is outside the pkg closure, that explains why downgrading just ROCm was not enough to make my DaVinci work again.

Also, I found out that mmap and msync are NOT used to copy data from RAM to VRAM. With ROCm, hipMemcpy should be used. So my theory above is wrong :/ Then I don't know why I have all those msync errors.
