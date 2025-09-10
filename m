From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/environment.memoryAllocator.provider: Building with scudo is broken
Date: Wed, 10 Sep 2025 13:48:00 +0000
Message-ID: <437368.c3275063490@nixpkgs.nixlore.dev>
In-Reply-To: <437368@nixpkgs.nixlore.dev>
References: <437368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437368#issuecomment-3275063490
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `imports = [(modulesPath + "/profiles/hardened.nix")];` 
also leads to this error
