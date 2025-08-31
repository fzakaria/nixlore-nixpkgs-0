From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 31 Aug 2025 19:21:24 +0000
Message-ID: <436358.c3240357246@nixpkgs.nixlore.dev>
In-Reply-To: <436358@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#issuecomment-3240357246
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran `nixpkgs-review pr 436358` on `aarch64-darwin` and `aarc64-linux` and it seemed to be a no-op which seems weird.

Not weird, but expected, in fact the goal, even. Also note the "rebuild: 0" labels for both linux and darwin. This is supposed to be a pure refactor that doesn't change any builds, so that's alright.
