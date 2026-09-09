From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bbedit: 15.5.5 -> 16.0.3"
Date: Wed, 09 Sep 2026 09:19:32 +0000
Message-ID: <561539.c5599494222@nixpkgs.nixlore.dev>
In-Reply-To: <561539@nixpkgs.nixlore.dev>
References: <561539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561539#issuecomment-5599494222
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should mark it as broken too? The reported error should affect both 15.5.5 and 16.0.3 under latest OS

Last time that reported error happened, dontFixup fixed it, but since my last review I stepped down as bbedit maintainer and stopped using nix-darwin, so the package is currently orphaned.

Edit: https://github.com/NixOS/nixpkgs/pull/561545 looks promising, hopefully issue author can review it.
