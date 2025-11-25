From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Tue, 25 Nov 2025 15:07:32 +0000
Message-ID: <463615.c3576126391@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3576126391
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing and it seems for me, the problem is only with the `unifont` font package, which is the only CJK-capable font installed by default. Installing `noto-fonts-cjk-sans` or `noto-fonts-cjk-serif` causes chrome to use them instead and CJK characters are displayed properly.
