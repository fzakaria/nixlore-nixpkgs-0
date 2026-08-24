From: "MysaaJava" <MysaaJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add a package for Archipelago version of sm64ex
Date: Mon, 24 Aug 2026 13:51:05 +0000
Message-ID: <554833.c5396173522@nixpkgs.nixlore.dev>
In-Reply-To: <554833@nixpkgs.nixlore.dev>
References: <554833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554833#issuecomment-5396173522
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with separating sm64ap. Especially since sm64ex should not be updated so often, and therefore the build system should not be changed.

Thank you for the link, my version has some pros, like for example, having apcpp and the dependencies built as separate package/derivations, rather that the weird use of submodules. I'll borrow some patch files from it.

And about the number of archipelago players on nixos, well don't forget people who use nix as a package manager, especially since the default behaviour of sm64ap on linux is to get a program that compiles the repository.
