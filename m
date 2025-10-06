From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Mon, 06 Oct 2025 18:03:34 +0000
Message-ID: <433029.c3373140892@nixpkgs.nixlore.dev>
In-Reply-To: <433029@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029#issuecomment-3373140892
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would want to package AIK in nixpkgs as unfree software and then patch seubuntu_libs.libaik so that it uses AIK from nixpkgs. Otherwise, any package and development environment that depends on `seubuntu_libs.libaik` will need an FHS env to work.

I've found a way to patch libaik and have opened up a new PR for it: #449137
Thanks for the suggestion.

> (Also downloading unfree executable binaries at run time to implement a core functionality seems fishy?)

Most binaries in that repository are statically compiled and open source. I haven't checked them all since there are quite a few but you're right about that part. Marking the packages as unfree should be fine though I think?
