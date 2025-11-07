From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: allow overriding clang and clad_src via finalAttrs
Date: Fri, 07 Nov 2025 18:47:43 +0000
Message-ID: <459533.c3504245784@nixpkgs.nixlore.dev>
In-Reply-To: <459533@nixpkgs.nixlore.dev>
References: <459533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459533#issuecomment-3504245784
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM! I'm just curious though: you had any specific usecase for that?

I'm building custom `root` with `-DCMAKE_CXX_STANDARD=20` and that breaks in `llvm_18`. I'm looking to build with builtin stuff for a test, and possibly patch those dependencies.
