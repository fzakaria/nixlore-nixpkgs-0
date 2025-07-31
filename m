From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsfg-vk{-ui}: init at 1.0.0
Date: Thu, 31 Jul 2025 18:06:48 +0000
Message-ID: <429715.c3140894498@nixpkgs.nixlore.dev>
In-Reply-To: <429715@nixpkgs.nixlore.dev>
References: <429715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429715#issuecomment-3140894498
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you plan on adding a module like the one in your flake?

I don't think it's needed because the implicit layer already gets registered correctly when adding this package to the environment (same as mangohud for example). the enable option from my flake would be redundant.
Is there any other option you mean? Setting the lsfg config options within Nix is probably a better fit for Home Manager
