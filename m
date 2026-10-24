From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Sat, 24 Oct 2026 17:27:13 +0000
Message-ID: <572133.c6387297915@nixpkgs.nixlore.dev>
In-Reply-To: <572133@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#issuecomment-6387297915
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys, I used the `--llvm` option for now to build every platform using host tools. Also, I've added a patch for the QEMU PLIC fix from the master branch, but the rev is preserved to match the one inside the `microkit-manifest`.
