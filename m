From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.lldb add cross-compilation support
Date: Wed, 27 May 2026 11:36:24 +0000
Message-ID: <520654.r4372042312@nixpkgs.nixlore.dev>
In-Reply-To: <520654@nixpkgs.nixlore.dev>
References: <520654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520654#pullrequestreview-4372042312
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd rather lose the first commit.  This means we're likely to end up building multiple tblgen derivations to build LLVM, and it's a lot of extra complexity.  Mass rebuilds are fine.
