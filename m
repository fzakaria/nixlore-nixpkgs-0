From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: fixup and make vscode work
Date: Sat, 24 Jan 2026 06:51:01 +0000
Message-ID: <481670.c3793997926@nixpkgs.nixlore.dev>
In-Reply-To: <481670@nixpkgs.nixlore.dev>
References: <481670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481670#issuecomment-3793997926
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `aarch64-darwin` build requires rosetta installed on the system, which is why some runners cannot build it. not very reproducible (sigh) but it is what it is, not much we can change about it. Not sure about the x86_64 build, but everything else works so I'm happy to merge.
