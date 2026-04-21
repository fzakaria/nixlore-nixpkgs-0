From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 11:06:58 +0000
Message-ID: <509610.c4288041040@nixpkgs.nixlore.dev>
In-Reply-To: <509610@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#issuecomment-4288041040
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kruemmelspalter Correct. Here are a few tests for (maybe similar) network-facing services that I wrote and that you can use for inspiration.

- https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/alps.nix
- https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/c2fmzq.nix
- https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/shadowsocks/common.nix

Maybe these days agentic coding tools like Claude Code or ChatGPT Codex are good enough to author the test for you, so you only have to understand and validate it.
