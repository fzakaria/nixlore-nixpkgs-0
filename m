From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: use `-fmacro-prefix-map` to scrub `__FILE__` references
Date: Thu, 31 Jul 2025 19:34:50 +0000
Message-ID: <429880.c3141127152@nixpkgs.nixlore.dev>
In-Reply-To: <429880@nixpkgs.nixlore.dev>
References: <429880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429880#issuecomment-3141127152
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the path is all digits with the current gcc patch then it is not changed: information is not lost, you just get the unwanted reference. So I maintain that the path mangling is invertible.
