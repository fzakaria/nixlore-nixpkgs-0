From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Wed, 27 Aug 2025 20:27:06 +0000
Message-ID: <427145.c3229645847@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3229645847
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have laid out the design space quite well and I am not sure. When we use release.nix I see corner cases where we might be in danger of doing rebuilds of master in our job which don’t have anything to do with haskell-updates but might drain our build shares. Otoh I can’t think of a concrete scenario where this could happen unless someone else merges mass-rebuilds to master.
