From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Fri, 26 Jun 2026 22:01:36 +0000
Message-ID: <534821.c4813724406@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#issuecomment-4813724406
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Diax170 I'm not convinced having a separate package for udev rules is the way to go. The common pattern in Nixpkgs is to package just the main executable and use modules to handle the rest of the system setup.

I am somewhat new to Nix packaging so thanks for pointing that out. Sorry, I currently don't have access to my main machine so you can make the amendments yourself if you want to.

Edit: I found an [old commit](https://github.com/Diax170/bezel/compare/428d0abcaecbc0ee35ee852e03ec671b517ca43d...dff61357f1deb3d85ea6af2655cd4e733512f5d7#diff-4ad855f964337fecadb8cfa4374fbfe8a041edd28e60398a91b85c927fd8862f) of mine that had an enableUdevRule option. This is an older version of the module with some mistakes but I'm providing it just for reference
