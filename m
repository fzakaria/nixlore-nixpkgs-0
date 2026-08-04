From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add warning about cfg.package
Date: Tue, 04 Aug 2026 16:30:28 +0000
Message-ID: <549200.c5181868569@nixpkgs.nixlore.dev>
In-Reply-To: <549200@nixpkgs.nixlore.dev>
References: <549200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549200#issuecomment-5181868569
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you override the package badly enough that the file structure changes, you can't expect things to continue working.

isn't that what warnings are for? it's pretty common for me to override a package like this, and the current implementation fails silently. 

> This is IFD

rip, is there a different way to do this?
