From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/virtualbox-host: drivers missing
Date: Sun, 12 Oct 2025 11:09:14 +0000
Message-ID: <446298.c3394175624@nixpkgs.nixlore.dev>
In-Reply-To: <446298@nixpkgs.nixlore.dev>
References: <446298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446298#issuecomment-3394175624
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5da4a26309e796daa7ffca72df93dbe53b8164c7/nixos/modules/virtualisation/virtualbox-host.nix#L160

the drivers are correctly not there, according to the module

i don't use the kvm option, but sounds like you maybe need some documentation on how to use or configure virtualbox with kvm?
