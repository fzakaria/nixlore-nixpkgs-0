From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: drop useless dependency for Windows; mark as supported
Date: Sat, 14 Nov 2026 02:29:46 +0000
Message-ID: <565671.c6870226078@nixpkgs.nixlore.dev>
In-Reply-To: <565671@nixpkgs.nixlore.dev>
References: <565671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565671#issuecomment-6870226078
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both are known issues, it's good to know it didn't find anything else though. I'll fix up the Linux binaries being included when the predecessors are merged. The embedded compilers are waiting on upstream, but that file workaround is new and helpful, I might add that as an interim for cross cases.
