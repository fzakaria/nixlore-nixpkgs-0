From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ioquake3: fix riscv cross-compiation
Date: Mon, 10 Aug 2026 19:34:34 +0000
Message-ID: <550737.c5245034102@nixpkgs.nixlore.dev>
In-Reply-To: <550737@nixpkgs.nixlore.dev>
References: <550737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550737#issuecomment-5245034102
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting find. I always assumed mumble was used for in game voice chat via the libraries, and hosted directly on the dedicated server. Do you have any details how the integration is supposed to happen? Just looking at https://github.com/ioquake/ioq3/blob/main/docs/voip-readme.txt suggested to me that there is a builtin voip chat that doesn't require starting a background program.

Worst case risc5 builds just remove that dependency.
