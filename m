From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Sun, 23 Aug 2026 00:19:41 +0000
Message-ID: <504200.c5383338667@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5383338667
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using the commit mentioned [above](https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5089086199).
> 
> Is it possible to setup/use https://extensions.bulwarkmail.org/extension/pgp-true-end-to-end ?

I just finished plugins. You should be able to set `services.bulwark.plugins = [ pkgs.bulwark-plugins.pgp-true-end-to-end ];`
The plugins are loaded and enabled, I hope they really work but I’ll test that tomorrow (or in a few hours because it’s past midnight :))
