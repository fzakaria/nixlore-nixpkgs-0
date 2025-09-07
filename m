From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 11:59:09 +0000
Message-ID: <440273.r3194380709@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#pullrequestreview-3194380709
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to see some of the ugly conditionals disappear (e.g. from #347887 and #348568 🤐)!

- 54d55876a456180a837ca467b6f6124e199cab15 seems to prematurely remove some patches that belong in the LLVM 15 removal commit.
