From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_23.{clang,lldb,llvm}-manpages: fix broken build
Date: Mon, 28 Sep 2026 16:44:39 +0000
Message-ID: <567728.c5874482515@nixpkgs.nixlore.dev>
In-Reply-To: <567728@nixpkgs.nixlore.dev>
References: <567728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567728#issuecomment-5874482515
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame This PR should fix the broken builds of following packages:

- `llvmPackages_23.clang-manpages`
- `llvmPackages_23.lldb-manpages`
- `llvmPackages_23.llvm-manpages`

Neither of them has ever been built successfully in Hydra for any platform (`x86_64-linux`, `aarch64-linux`, nor `aarch64-darwin`).
