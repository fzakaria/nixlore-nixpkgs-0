From: "jtliang24" <jtliang24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openblas
Date: Tue, 23 Jun 2026 17:57:05 +0000
Message-ID: <534670.c4782011963@nixpkgs.nixlore.dev>
In-Reply-To: <534670@nixpkgs.nixlore.dev>
References: <534670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534670#issuecomment-4782011963
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue. To temporarily bypass this, I set `pipewire.alsa.support32Bit = false`
