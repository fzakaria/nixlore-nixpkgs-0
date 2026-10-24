From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Sat, 24 Oct 2026 18:02:33 +0000
Message-ID: <572133.c6387665959@nixpkgs.nixlore.dev>
In-Reply-To: <572133@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#issuecomment-6387665959
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated version no longer uses pkgsCross: it builds the complete SDK with a single host LLVM toolchain.
I’m not very familiar with seL4, so I’d like to hear other opinions on this. That said, this approach feels cleaner to me.
