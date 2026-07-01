From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnat: 13.2.0 -> 15.2.0, bootstrap with gnat-bootstrap15/16
Date: Wed, 01 Jul 2026 13:32:38 +0000
Message-ID: <525156.c4855478166@nixpkgs.nixlore.dev>
In-Reply-To: <525156@nixpkgs.nixlore.dev>
References: <525156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525156#issuecomment-4855478166
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann when you have the time could you look at this? Would be a great help, especially in the side effect of bringing ghdl to aarch64-linux. Sadly, there isn't much I can do about the failing CI, it stems from the cc-wrapper not setting `__structuredAttrs = true`, as it's the wrapped versions of gnat-bootstrap that fail.
