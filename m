From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: added option to specify device addresses
Date: Thu, 22 Oct 2026 09:10:15 +0000
Message-ID: <577178.rc4346514669@nixpkgs.nixlore.dev>
In-Reply-To: <577178.patch.ada48f12f5e1@nixpkgs.nixlore.dev>
References: <577178@nixpkgs.nixlore.dev> <577178.patch.ada48f12f5e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577178#discussion_r4346514669
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix

I don't understand why do you need this PR, this is a freeform submodule - just set whatever key you need to set inside it. If the module doesn't need to give special attention to this option, then there's no need to add it explicitly. If you think the docs could have been clearer in order to help you figure that out by yourself, then please explain why and maybe suggest to fix them.
