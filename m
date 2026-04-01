From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: fix (some of) the ilmbase fallout
Date: Wed, 01 Apr 2026 06:24:17 +0000
Message-ID: <505471.c4167808557@nixpkgs.nixlore.dev>
In-Reply-To: <505471@nixpkgs.nixlore.dev>
References: <505471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505471#issuecomment-4167808557
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/501924 flagged ilmbase as insecure properly, which broke eval of all of these packages that don't even actually use it.

re: darktable: it was me that added the comment, so I know it's safe to remove. Should have been a separate commit though, my bad.
