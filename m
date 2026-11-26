From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vscodium-from-source: init 1.143.17232 ; and nixos/vscodium-server module
Date: Thu, 26 Nov 2026 21:38:37 +0000
Message-ID: <593801.c7203923138@nixpkgs.nixlore.dev>
In-Reply-To: <593801@nixpkgs.nixlore.dev>
References: <593801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593801#issuecomment-7203923138
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126213837.tzCWQu0k4nWeUURyy9GzrahASXUNhV5im3RBix5acTA@z>

@dguenther @emilytrau as maintainers of openvscode-server, how do you feel about deprecating `openvscode-server` in favor or `vscodiumFromSource.web`?

I've done a review of the openvscode-server patchset, versus vscodium's patches. I didn't find anything that we'd want to upstream to vscodium, or even take on ourselves: Product identity (including local state folders) can already be overridden with the vscodium harness, so we could feasibly even do full successor to openvscode-server ...
