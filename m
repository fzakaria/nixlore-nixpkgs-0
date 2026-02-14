From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: don't use `/tmp` as a temp directory
Date: Sat, 14 Feb 2026 06:02:59 +0000
Message-ID: <490281.r3801083706@nixpkgs.nixlore.dev>
In-Reply-To: <490281@nixpkgs.nixlore.dev>
References: <490281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490281#pullrequestreview-3801083706
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Built it a few times, and tested multiple builds with and without these changes and it does improve things. Haven't tested the `tlaps` stuff explicitly, but I would assume it works the same, and it passes the `nixpkgs-review` build.

As a side note, what `nixpkgs-review` version are you using to build both `aarch64-darwin` and `x86_64-linux` at the same time? How does that work? Do you just run it on macOS and then cross compile the linux version or something? I'm curious.

Reviewed-by: sempiternal-aurora <sempiternal-aurora@users.noreply.github.com>
