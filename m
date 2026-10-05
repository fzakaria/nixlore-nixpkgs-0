From: "nielmin" <nielmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Mon, 05 Oct 2026 20:42:03 +0000
Message-ID: <569145.c6002543656@nixpkgs.nixlore.dev>
In-Reply-To: <569145@nixpkgs.nixlore.dev>
References: <569145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569145#issuecomment-6002543656
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix cache doesn't cache `unfree` software, which includes [`rpcs3`](https://github.com/NixOS/nixpkgs/blob/494ce7fd23ff6a5dff39e1fb11e9b6f2ac74bf25/pkgs/by-name/rp/rpcs3/package.nix#L174)
