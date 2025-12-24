From: "njdom24" <njdom24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Wed, 24 Dec 2025 14:13:17 +0000
Message-ID: <433058.c3689871008@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3689871008
X-GitHub-Login: njdom24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalyanoliveira You're right. Looking at [the module](https://github.com/NixOS/nixpkgs/blob/a6531044f6d0bef691ea18d4d4ce44d0daa6e816/nixos/modules/services/networking/sunshine.nix#L183), it won't generate a config file if your `apps` is empty.

It should probably check if you added `settings` too...
