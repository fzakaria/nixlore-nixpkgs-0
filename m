From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.s390x.hello
Date: Wed, 13 Aug 2025 15:35:13 +0000
Message-ID: <428260.c3184420368@nixpkgs.nixlore.dev>
In-Reply-To: <428260@nixpkgs.nixlore.dev>
References: <428260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428260#issuecomment-3184420368
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever I'm no IBM/Z expert, but there here https://bugs.launchpad.net/ubuntu-z-systems/+bug/2064538
they are saying:
> `-fno-omit-frame-pointer` does not provide any improvements (backtraces or otherwise) and only reduces performance, `-fno-omit-frame-pointers` should not be used on IBM Z.

Maybe this issue should be raised to rust toolchain, to ignore `-fno-omit-frame-pointer` option?
