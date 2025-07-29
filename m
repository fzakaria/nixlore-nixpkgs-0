From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nscd: DNS leaks through namespaces
Date: Tue, 29 Jul 2025 08:21:13 +0000
Message-ID: <428554.c3131233682@nixpkgs.nixlore.dev>
In-Reply-To: <428554@nixpkgs.nixlore.dev>
References: <428554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428554#issuecomment-3131233682
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as we keep using nsn(c)d (and I don't have another good idea on how to do NSS on NixOS otherwise [^1]), teaching nsncd network namespace awareness might be the most viable path forward, so it'd be a good idea to discuss this upstream.

[^1]: https://flokli.de/posts/2022-11-18-nsncd/#whats-problematic-with-it
