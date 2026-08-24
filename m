From: "blahai" <blahai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: build libLLVM with LTO by default (GCC fat-LTO)
Date: Mon, 24 Aug 2026 10:14:02 +0000
Message-ID: <532479.c5393795320@nixpkgs.nixlore.dev>
In-Reply-To: <532479@nixpkgs.nixlore.dev>
References: <532479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532479#issuecomment-5393795320
X-GitHub-Login: blahai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fat LTO seems a bit "overkill" to enable by default for the cost/gain, however thin LTO could be worth considering as it gives comparable gains for a much smaller compile time penalty. 

[llvm blog about it](https://blog.llvm.org/2016/06/thinlto-scalable-and-incremental-lto.html)
