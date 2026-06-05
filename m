From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: Refusing to evaluate with Electron version 39.8.10 is EOL
Date: Fri, 05 Jun 2026 07:35:44 +0000
Message-ID: <528213.c4629240290@nixpkgs.nixlore.dev>
In-Reply-To: <528213@nixpkgs.nixlore.dev>
References: <528213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528213#issuecomment-4629240290
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That PR packages the new, db based Logseq.
I don't know how compatible it is with the current logseq, and it is still in development.
I am still working on a way to patch the current version to work with electron 40+

Until then, you can either ignore the insecure warning and build logseq yourself.
Or you can also just have a separate pinned nixpkgs pointing at a revision where Electron 39 was not marked insecure, because then you can use the cache and not have to build it yourself.
