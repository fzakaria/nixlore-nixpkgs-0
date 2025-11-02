From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.warp-lang: 1.9.0 -> 1.9.1, fix build
Date: Sun, 02 Nov 2025 15:09:06 +0000
Message-ID: <456471.c3478032850@nixpkgs.nixlore.dev>
In-Reply-To: <456471@nixpkgs.nixlore.dev>
References: <456471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456471#issuecomment-3478032850
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `warp-lang` v1.10.0 has been released. However, I still hope this PR can be merged and backported to 25.11 to fix the build issue during the ZHF period.
Since v1.10.0 announced the removal of the `warp.sim` module, it’s not suitable for backporting. I’ll open a new PR to bump the version instead.
