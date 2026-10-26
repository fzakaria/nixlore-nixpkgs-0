From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 17:57:22 +0000
Message-ID: <578908.c6423484134@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#issuecomment-6423484134
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kilyanni Ready for review. UMF builds on x86_64-linux and aarch64-linux now (results above). intel-llvm and the packages built with it still fail on the clang Sphinx docs warnings, which #578539 fixes. The shebang patch is the one from your upstream PR, which got merged this morning.
