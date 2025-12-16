From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tun2proxy: Move the library files to the lib output
Date: Tue, 16 Dec 2025 16:54:11 +0000
Message-ID: <471358.c3661498630@nixpkgs.nixlore.dev>
In-Reply-To: <471358@nixpkgs.nixlore.dev>
References: <471358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471358#issuecomment-3661498630
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that's right, but putting the libraries in the dev output won't affect the cc wrapper picking them up?

I have no clue. This is the first time I'm creating a package with multiple outputs.

To make sure that I understand the problem correctly,
Do you mean that if we move the libraries into the `dev` output and another package depends on `tun2proxy`, they won't be able to use it? 
Would it still be a problem if they use `tun2proxy.dev`?
