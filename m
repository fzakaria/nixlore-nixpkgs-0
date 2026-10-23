From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 12:33:03 +0000
Message-ID: <576266.c6364960987@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6364960987
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>      Side note: since this concerns `tuxedo-rs` and not `tuxedo-drivers`, it should probably be a separate PR.

Exactly my thinking. That means we could already start a merge request to version-bump tuxedo-drivers for nixpkgs, right? But this still needs this postpatch makefile stuff or should we wait for something settling there on kernel depmod changes settling here?
