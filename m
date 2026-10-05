From: "nielmin" <nielmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Mon, 05 Oct 2026 19:25:58 +0000
Message-ID: <569145.c6001511695@nixpkgs.nixlore.dev>
In-Reply-To: <569145@nixpkgs.nixlore.dev>
References: <569145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569145#issuecomment-6001511695
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>i dont think a package should require GH tokens and SSH keys, no?

The package doesn't require anything. It's GitHub. 

The only other thing I can recommend is removing [this line](https://github.com/src441/nixOS-config/blob/0b92048232797e71bce5bcb286a7fb6b3854a6d5/configuration.nix#L50), and rebuild.
