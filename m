From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitui (aarch64-darwin)
Date: Sun, 30 Nov 2025 22:25:25 +0000
Message-ID: <450861.c3593659973@nixpkgs.nixlore.dev>
In-Reply-To: <450861@nixpkgs.nixlore.dev>
References: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861#issuecomment-3593659973
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this broke with LLVM commit [94821ce45fe93aa78cc5ea03cd9deac91b7af127](https://github.com/llvm/llvm-project/commit/94821ce45fe93aa78cc5ea03cd9deac91b7af127). With that commit, it became an error. With some later commit, it then became a compiler crash. Looks fairly complicated to fix.

It also appears that if gitui releases a new version that the new version is likely to work.
