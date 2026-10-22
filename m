From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: add riscv64-linux support
Date: Thu, 22 Oct 2026 22:51:56 +0000
Message-ID: <573539.c6353067699@nixpkgs.nixlore.dev>
In-Reply-To: <573539@nixpkgs.nixlore.dev>
References: <573539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573539#issuecomment-6353067699
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this won't detect when the upstream fix is merged in, could you use fetchpatch and limit it to the cmakelists file?
