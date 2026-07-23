From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer: add missing `requests` dependency
Date: Thu, 23 Jul 2026 14:31:14 +0000
Message-ID: <544692.c5059643501@nixpkgs.nixlore.dev>
In-Reply-To: <544692@nixpkgs.nixlore.dev>
References: <544692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544692#issuecomment-5059643501
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 2 packages failed to build:

Was this passing on x86 before the PR? I rebased just in case, but can't reproduce a failure locally on arm64 (granted I was running nixpkgs-review without the cudaSupport flag; with the flag it eventually errors out with some bogus `/setup: No such file or directory` error in stdenv which seems even more unrelated).
