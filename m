From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: fix tests on sandboxed Darwin with recent Nix/Lix
Date: Sat, 16 Aug 2025 21:30:01 +0000
Message-ID: <429415.c3193917126@nixpkgs.nixlore.dev>
In-Reply-To: <429415@nixpkgs.nixlore.dev>
References: <429415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429415#issuecomment-3193917126
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I tried rebuilding libuv on b029d0b32e97274bf87d2b562feeaba7016ba9d5 on `aarch64-darwin` with Lix 2.93.3 but [it succeeded without this patch](https://gist.github.com/al3xtjames/d1dd48e908609770d0d88e28de5610ea). The change looks fine though.
