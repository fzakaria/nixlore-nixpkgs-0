From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/captive-portal: Fails to initialize due to wrong interface
Date: Sat, 08 Nov 2025 12:18:51 +0000
Message-ID: <459539.c3506496316@nixpkgs.nixlore.dev>
In-Reply-To: <459539@nixpkgs.nixlore.dev>
References: <459539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459539#issuecomment-3506496316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend to overwrite https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/captive-browser.nix#L132 with something that fits your setup. 

Also on another side note: i am not the maintainer of that module
