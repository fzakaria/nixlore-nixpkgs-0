From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2025.2 -> 2025.6
Date: Wed, 16 Jul 2025 14:17:30 +0000
Message-ID: <425788.c3078817430@nixpkgs.nixlore.dev>
In-Reply-To: <425788@nixpkgs.nixlore.dev>
References: <425788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425788#issuecomment-3078817430
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to configure automatic updates for the future while we are at it?

This should be as easy as adding `passthru.updateScript = nix-update-script { };` to the derivation
