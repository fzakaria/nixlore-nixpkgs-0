From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing: migrate to remove PCRE usage
Date: Mon, 17 Aug 2026 10:11:48 +0000
Message-ID: <553268.c5314709217@nixpkgs.nixlore.dev>
In-Reply-To: <553268@nixpkgs.nixlore.dev>
References: <553268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553268#issuecomment-5314709217
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking around a bit more, I found `${pkgs.groff.doc}/share/doc/*/examples/mom/README.txt`. This is a bit longer and fits into the pattern of other files here.  I would go for that file (if the test succeeds with this file -- I haven't tested).
