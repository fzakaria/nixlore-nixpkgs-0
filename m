From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.lld: LLD 21 (`lld_21`) compiled with GCC 16 (`gcc16`) results in a broken linker during partial linking
Date: Wed, 07 Oct 2026 19:32:50 +0000
Message-ID: <571232.c6045330205@nixpkgs.nixlore.dev>
In-Reply-To: <571232@nixpkgs.nixlore.dev>
References: <571232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571232#issuecomment-6045330205
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it resolves the bug, but need to run the reproducing script with `AFFECTED=github:NixOS/nixpkgs/refs/pull/568680/head` to make sure.
