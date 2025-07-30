From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Wed, 30 Jul 2025 12:47:11 +0000
Message-ID: <428306.c3136176072@nixpkgs.nixlore.dev>
In-Reply-To: <428306@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#issuecomment-3136176072
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I think this is definitely something that should be reported and fixed upstream. We don't have to use libcxxStdenv for any other part of LLVM, so I'd be hesitant to override it here long term, when there's not any fundamental reason flang should be different.

I've opened an issue upstream: [llvm/llvm-project#151321](https://github.com/llvm/llvm-project/issues/151321).
What would you suggest as the next step for this PR?
From what I can tell, the issue should also affect the mlir package, not just flang.
