From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocks: pin boost to fix build
Date: Tue, 03 Mar 2026 21:57:46 +0000
Message-ID: <496084.c3993798661@nixpkgs.nixlore.dev>
In-Reply-To: <496084@nixpkgs.nixlore.dev>
References: <496084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496084#issuecomment-3993798661
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most proper way would be to git clone nixpkgs, checkout this branch, and then `nix-build -A codeblocksFull`and try running the result 

in this case though I think you could also just override your codeblocks to test it, since that should do roughly the same thing.
