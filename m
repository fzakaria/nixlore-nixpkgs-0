From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Thu, 07 May 2026 06:21:43 +0000
Message-ID: <514323.rc3199282161@nixpkgs.nixlore.dev>
In-Reply-To: <514323.rc3178064112@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.rc3178064112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3199282161
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/clang-scan-deps-wrapper.sh b/pkgs/build-support/cc-wrapper/clang-scan-deps-wrapper.sh

I understand what you mean. However, if we unify this with the clangd wrapper, the `wrap` script can no longer be used directly as the wrapper script. That is why I kept this as a separate wrapper.

Could you clarify what implementation you would prefer here?
