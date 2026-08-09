From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: investigate usage of `unittest`
Date: Sun, 09 Aug 2026 17:22:02 +0000
Message-ID: <550532.c5232764823@nixpkgs.nixlore.dev>
In-Reply-To: <550532@nixpkgs.nixlore.dev>
References: <550532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550532#issuecomment-5232764823
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also be worth trying to migrate these to `pytestCheckHook` directly. pytest is (mostly) compatible with unittest and `pytestCheckHook` would allow us to set `disabledTests` etc. nicely, whereas `unittestCheckHook` only supports `unittestFlags`.

See also https://nixos.org/manual/nixpkgs/unstable/#using-unittestcheckhook.
