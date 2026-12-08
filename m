From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Tue, 08 Dec 2026 17:08:31 +0000
Message-ID: <562683.c7524630360@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-7524630360
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly `llvmPackages_23` are already used in 26.11

indeed, our `rustc` (and several packages which explicitly inherit rustc's llvm) already is on llvm 23 as some bugs were popping up with the old llvm 21. that issue shooould be unrelated to this pr, generally speaking (though this may make that more widespread).
