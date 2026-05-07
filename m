From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Thu, 07 May 2026 08:00:52 +0000
Message-ID: <514323.rc3199832239@nixpkgs.nixlore.dev>
In-Reply-To: <514323.rc3178064112@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.rc3178064112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3199832239
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/clang-scan-deps-wrapper.sh b/pkgs/build-support/cc-wrapper/clang-scan-deps-wrapper.sh

Indeed, we'd have to do a substitution on it, just like we do with cc-wrapper.
