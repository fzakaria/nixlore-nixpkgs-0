From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadowsocks-libev: drop; {nixos/tests/shadowsocks, nixos/shadowsocks}: swap to shadowsocks-rust
Date: Sun, 07 Jun 2026 10:15:02 +0000
Message-ID: <528827.r4444856002@nixpkgs.nixlore.dev>
In-Reply-To: <528827@nixpkgs.nixlore.dev>
References: <528827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528827#pullrequestreview-4444856002
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why? There is no reason to remove a perfectly functional package that is still properly maintained upstream. Is this about `shadowsocks-libev` not having a maintainer in nixpkgs? While I am fine with changing the default for the module from `shadowsocks-libev` to `shadowsocks-rust` (please guard the change by `config.system.stateVersion` and add an entry in the release notes), I strongly oppose its removal.
