From: "0x5t4l1n" <0x5t4l1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: set PYTHONPATH so subprocesses can find dependencies
Date: Wed, 28 Oct 2026 07:52:31 +0000
Message-ID: <575605.c6463669402@nixpkgs.nixlore.dev>
In-Reply-To: <575605@nixpkgs.nixlore.dev>
References: <575605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575605#issuecomment-6463669402
X-GitHub-Login: 0x5t4l1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated in commit 30787727. Rebased onto current master 4a104e2e after #575801 merged; fixed makeWrapperArgs so --set, variable name, and value are separate arguments for FRONTEND_BUILD_DIR and PYTHONPATH; retained shared pyDeps and the requested concise subprocess comment. Validation: git diff --check passes. Nix evaluation tools are unavailable in this Windows environment, so nixpkgs CI should perform the package evaluation/build.
