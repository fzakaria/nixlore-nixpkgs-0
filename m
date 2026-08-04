From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/asusd: restore declarative configs on restart
Date: Tue, 04 Aug 2026 14:27:25 +0000
Message-ID: <548037.c5180448266@nixpkgs.nixlore.dev>
In-Reply-To: <548037@nixpkgs.nixlore.dev>
References: <548037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548037#issuecomment-5180448266
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. What if make it optional?
> 
>     2. I don't think the daemon should have write-access to the config; feels like an nix module anti-pattern to allow this behavior

option with default to true should be fine, and if the tries to modify these files we can always just turn the toggle off.
