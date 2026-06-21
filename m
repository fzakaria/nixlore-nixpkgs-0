From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallow: init at 2.101.0
Date: Sun, 21 Jun 2026 09:19:24 +0000
Message-ID: <517241.c4761506587@nixpkgs.nixlore.dev>
In-Reply-To: <517241@nixpkgs.nixlore.dev>
References: <517241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517241#issuecomment-4761506587
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BartWaardenburg `bunx fallow-mcp` errors out with:

`error: GET https://registry.npmjs.org/fallow-mcp - 404`

Also, in my experience, `npm` is pretty notorious when it comes to working with Nix's declarative nature. It would be better to expose `fallow-mcp` and `fallow-lsp` as standalone binary packages that users can install and run directly.
