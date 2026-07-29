From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workrave: 1.10.54 -> 1.11.1
Date: Wed, 29 Jul 2026 13:24:20 +0000
Message-ID: <546163.c5118355885@nixpkgs.nixlore.dev>
In-Reply-To: <546163@nixpkgs.nixlore.dev>
References: <546163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546163#issuecomment-5118355885
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I can tell right away that the GNOME shell applet won't work because you haven't patched it. See this: https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package

That's why I pointed you to my flake, because it has the needed patching. You probably can just take its package.nix and associated patches, change the Workrave version, and it will likely just work.
