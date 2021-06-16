From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Wed, 16 Jun 2021 15:16:44 +0000
Message-ID: <101979.c862468162@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-862468162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this after encountering #60919 [fortify hardening still overrides debug builds in many cases](https://github.com/NixOS/nixpkgs/issues/60919). The wiki also [suggests](https://nixos.wiki/wiki/C) that setting the environment variable should work:

> To disable all hardening options one can export the environment variable hardeningDisable="all".
