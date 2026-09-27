From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitMinimal: add rust support
Date: Sun, 27 Sep 2026 07:03:18 +0000
Message-ID: <566516.c5853622133@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516#issuecomment-5853622133
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the scary thing may be sliding Rust earlier into the bootstrap process (or making it easy for someone to accidentally do it without thinking about it) depending on what in bootstrap depends on `fetchgit`. I thiiiiink we don't depend on anything other than `fetchurl` for stdenv bootstrapping, but... hm.
