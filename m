From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_10 init
Date: Sat, 07 Nov 2026 14:27:19 +0000
Message-ID: <578136.c6708174116@nixpkgs.nixlore.dev>
In-Reply-To: <578136@nixpkgs.nixlore.dev>
References: <578136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578136#issuecomment-6708174116
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvmPackages` changes related to `clang-tidy` and `openmp` have merged.

Rebased to master. Added a commit to keep `release-attrPaths-gen.sh` working through the split point (and ran the script to update the json). https://github.com/NixOS/nixpkgs/pull/578136/changes/c374b825c934d872e5282a247cc97ff5f79f3879
