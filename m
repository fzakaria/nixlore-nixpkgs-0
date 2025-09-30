From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 16:32:42 +0000
Message-ID: <447402.c3352975723@nixpkgs.nixlore.dev>
In-Reply-To: <447402@nixpkgs.nixlore.dev>
References: <447402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447402#issuecomment-3352975723
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran the `lib` tests[1](#user-content-fn-1-89ebebc72c9c945db1f6ed77d889bcac) on this PR and they pass

Q: does the release test still cover various implementations of nix, e.g. lix & snix? I know historically they haven't had full parity with builtins, e.g. lix doesn't (didn't?) have `builtins.warn`. This makes me wonder if they have full parity with the prelude.
