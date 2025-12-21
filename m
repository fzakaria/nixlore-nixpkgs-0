From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ninja: failed to build simple C++ programs on macOS
Date: Sun, 21 Dec 2025 23:49:07 +0000
Message-ID: <472963.c3679742872@nixpkgs.nixlore.dev>
In-Reply-To: <472963@nixpkgs.nixlore.dev>
References: <472963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472963#issuecomment-3679742872
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Initially, `clang-scan-deps` failed to find any STL headers, so I have to add:

Yeah, that’ll probably break things. This is probably the bug fixed by https://github.com/NixOS/nixpkgs/pull/462747. Try `github:NixOS/nixpkgs/staging-next`. If it works, it’ll be fixed within the next couple weeks.
