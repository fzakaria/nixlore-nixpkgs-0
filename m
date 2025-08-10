From: "christo-auer" <christo-auer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Sun, 10 Aug 2025 09:51:20 +0000
Message-ID: <432051.c3172511463@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3172511463
X-GitHub-Login: christo-auer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi I've tried your patch, it built fine but the error persisted (see response by @bitterlox). I also tried adding `libstdc++` to `package.nix` as a runtime dependency via `buildInput`, however I am completely out of my depths here (and documentation on this is hard to find).
