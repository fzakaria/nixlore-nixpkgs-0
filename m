From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Sat, 05 Sep 2026 03:43:39 +0000
Message-ID: <553112.c5549122307@nixpkgs.nixlore.dev>
In-Reply-To: <553112@nixpkgs.nixlore.dev>
References: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112#issuecomment-5549122307
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this broke `lldb` and `mlir`. Both `strictDeps` and `__structuredAttrs` introduced regressions. See:

- https://github.com/NixOS/nixpkgs/pull/560068
- https://github.com/NixOS/nixpkgs/pull/560071

Also my attempt to squash one of the bad error-prone patterns treewide here: https://github.com/NixOS/nixpkgs/pull/560097
