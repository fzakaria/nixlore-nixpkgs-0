From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lean4: System.Platform.target is not set
Date: Wed, 17 Jun 2026 07:54:49 +0000
Message-ID: <532353.c4727436652@nixpkgs.nixlore.dev>
In-Reply-To: <532353@nixpkgs.nixlore.dev>
References: <532353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532353#issuecomment-4727436652
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the issue! I was a bit worried about this when I updated to 4.30.0 and noticed an error as we compile lean with gcc which doesn't support `--print-target-triple`: https://github.com/leanprover/lean4/blob/ca857655592a756158e225c9a759519b5d18e644/src/CMakeLists.txt#L35
