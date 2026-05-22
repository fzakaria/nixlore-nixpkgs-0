From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Fri, 22 May 2026 13:33:46 +0000
Message-ID: <520383.c4519151107@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4519151107
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a **Bun bug**, the implementation that needs to be branched off for WSL2 is the Bun implementation.

So, we have to:
1. **open an issue for Bun package reporting breakage in WSL2 platform** => https://github.com/NixOS/nixpkgs/issues/523047
2. **open a PR branching Bun for WSL2 platform**.
