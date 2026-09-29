From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] linuxPackages.nvidiaPackages.legacy_580: 580.173.02 -> 580.178.04
Date: Tue, 29 Sep 2026 15:00:14 +0000
Message-ID: <563993.c5892849522@nixpkgs.nixlore.dev>
In-Reply-To: <563993@nixpkgs.nixlore.dev>
References: <563993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563993#issuecomment-5892849522
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I'd rather not backport this if the only reason is to make `linux_latest` and other bleeding edge kernels compile. Because it is rather disruptive for people doing regular updates and if someone really want to do this they can use the `mkDriver` helper and the hashes you've just updated.

But I'm not a committer so I don't have a final say here anyway.
