From: "nielmin" <nielmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopodder: init at 1.2.1
Date: Thu, 02 Jul 2026 23:45:59 +0000
Message-ID: <537614.c4871356322@nixpkgs.nixlore.dev>
In-Reply-To: <537614@nixpkgs.nixlore.dev>
References: <537614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537614#issuecomment-4871356322
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `aarch64-darwin`

~~I think it's failing because I forget to enable CGO.~~
I set `env.CGO=0`, but I do not know enough about nix to know if that solved the issue. 

Building gopodder locally in a nix-shell using `go` does not result in an error for darwin-arm64.
