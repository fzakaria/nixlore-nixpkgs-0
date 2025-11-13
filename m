From: "storopoli" <storopoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jsonrpc-server: drop
Date: Thu, 13 Nov 2025 16:59:30 +0000
Message-ID: <460711.c3528787530@nixpkgs.nixlore.dev>
In-Reply-To: <460711@nixpkgs.nixlore.dev>
References: <460711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460711#issuecomment-3528787530
X-GitHub-Login: storopoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the political argument, which in my opinion is not a valid reason for a package removal, can we discuss technically what it means to "not be used by anyone"?

If you do a github search with `lang:nix python-jsonrpc-server NOT path:pkgs/development NOT path:pkgs/top-level` you can find at least 9 repos that uses `python-jsonrpc-server` in a Nix file. Where do we draw the line on "not be used by anyone"? 10 people? How do we measure it? Do we have any technical definition of ""not be used by anyone" anywhere in Nix?

Should we ask PyPI to remove the package from their repositories, then we can beyond any doub consider it "not be used by anyone"?

EDIT: `NOT path:pkgs/development NOT path:pkgs/top-level` is to filter out `nixpkgs` old and recent forks in the search results.
