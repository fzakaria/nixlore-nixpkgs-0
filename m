From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] gtk-doc: 1.35.1 -> 1.36.1
Date: Sun, 09 Aug 2026 11:27:40 +0000
Message-ID: <550581.c5231276575@nixpkgs.nixlore.dev>
In-Reply-To: <550581@nixpkgs.nixlore.dev>
References: <550581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550581#issuecomment-5231276575
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem like the passthru is used anywhere in nixpkgs on staging-26.05, but I agree it's probably better to not risk that and not do a backport.

1.36 only seems to contain changes related to the build tooling, no new functionality and 1.36.1 just fixes build warnings, so all packages in 26.05 should continue to work with 1.35 as well.
