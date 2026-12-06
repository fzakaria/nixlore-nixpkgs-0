From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.eigenpy: 3.13.0 -> 3.14.0 + clean, jrl-cmakemodules: fix, python3Packages.coal: add python3Packages.eigenpy.withCholmod support
Date: Sun, 06 Dec 2026 20:37:56 +0000
Message-ID: <597560.c7464522370@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560#issuecomment-7464522370
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks for double checking.

I did run that on darwin, but missed the big "18 packages failed to build" message…

let's turn accelerate support off for now, until we can spend more time on eigen v5
