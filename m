From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blast: 2.14.1 -> 2.17.0
Date: Tue, 03 Feb 2026 18:10:51 +0000
Message-ID: <484505.c3842864942@nixpkgs.nixlore.dev>
In-Reply-To: <484505@nixpkgs.nixlore.dev>
References: <484505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484505#issuecomment-3842864942
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that makeFlag already build all binaries, so the patches and new package are not required.  

I drop all those unnecessary stuffs. It became more simple than previous PR. 

Just bump the version and patch hardcoded path in update_blastdb.pl

In previous PR, GCC 15 problems are maybe due to my flake configuration
