From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/jellyfin-rpc: init at 1.12.0
Date: Wed, 04 Nov 2026 09:17:19 +0000
Message-ID: <573095.c6627202048@nixpkgs.nixlore.dev>
In-Reply-To: <573095@nixpkgs.nixlore.dev>
References: <573095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573095#issuecomment-6627202048
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no real reason to not be building from source here, and it would avoid the further implementation mistakes. I'm also pretty sure this attribute is completely inaccessible since it's still considered "dropped" in pkgs/top-level/aliases.nix
> 
> Lastly, I'd recommend changing the package name. Considering this is not even a fork of the original project (or at least rewritten from Rust to Python...?), using the same name as a package just recently dropped would be _extremely_ confusing and I wouldn't feel comfortable shipping that out

Hello, thank you for the review, I've considered rebuilding this package from source to better support multiple platforms. I've also renamed the package to `kennethsible-jellyfin-rpc` so we shouldn't have any trouble and the "jellyfin-rpc" can stay dropped as it is in the nixpkgs. Let me know your thoughts and I need someone to test this out on darwin!
