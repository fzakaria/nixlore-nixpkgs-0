From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Thu, 01 Oct 2026 06:48:21 +0000
Message-ID: <566972.c5926228647@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972#issuecomment-5926228647
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This backport includes `pcre` which was removed later on. Also I've tried it on 26.05 and this version fails to start its server for me, I think it hangs. On restart prints "dumped core". :(

I added the pcre removal commit, but I'm not able to reproduce the start failure you're describing

I did discover that the original PR broke darwin, though, so this might have to wait for https://github.com/NixOS/nixpkgs/pull/568908 (commit check doesn't seem to like that I included it already)
