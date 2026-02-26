From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_opencilk: init at 19.1.7 (OpenCilk v3.0)
Date: Thu, 26 Feb 2026 17:16:45 +0000
Message-ID: <494221.r3862433025@nixpkgs.nixlore.dev>
In-Reply-To: <494221@nixpkgs.nixlore.dev>
References: <494221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494221#pullrequestreview-3862433025
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't like this approach of directly entangling things into the LLVM setup. This is exactly why we support overrides and made LLVM easy to hack on without touching how it is in nixpkgs. If there's specific changes needed to make LLVM even easier to modify, sure that's fine.
