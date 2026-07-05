From: "gitRaiku" <gitRaiku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr: adding prjpeppercorn
Date: Sun, 05 Jul 2026 22:09:25 +0000
Message-ID: <530766.c4887756386@nixpkgs.nixlore.dev>
In-Reply-To: <530766@nixpkgs.nixlore.dev>
References: <530766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530766#issuecomment-4887756386
X-GitHub-Login: gitRaiku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw your PR but didn't like the fact it had no ability to select architectures and that tests were disabled, so i also made my own package for this.

https://github.com/gitRaiku/nextpnr-nix-package

I plan on submitting it to nixpkgs as well, but currently i am waiting for https://github.com/YosysHQ/nextpnr/pull/1743 and https://github.com/YosysHQ/nextpnr/issues/1676 to get fixed upstream, as i don't want to manually patch them in for this package.

As an aside this also contains packages for prjoxide and prjpeppercorn, as i saw the best way to get the gmpack binary packaged was to package prjpeppercorn separately. 

Thank you guys for the work, and hope at least something gets merged to nixpkgs soon :))
