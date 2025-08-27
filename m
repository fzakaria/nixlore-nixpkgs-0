From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.13-pyliblo3
Date: Wed, 27 Aug 2025 10:42:21 +0000
Message-ID: <437077.c3227677796@nixpkgs.nixlore.dev>
In-Reply-To: <437077@nixpkgs.nixlore.dev>
References: <437077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437077#issuecomment-3227677796
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a git bisect, this was caused by commit 7af9590. It seems pyliblo3 is not compatible with cython 3.1.x, there's a relevant PR gesellkammer/pyliblo3#15, but no release including it as of yet, so nixpkgs will probably need to carry a patch for it?
