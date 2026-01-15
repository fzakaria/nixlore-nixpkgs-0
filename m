From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh-askpass: init at 10.2.p1
Date: Thu, 15 Jan 2026 18:28:34 +0000
Message-ID: <478773.c3756287522@nixpkgs.nixlore.dev>
In-Reply-To: <478773@nixpkgs.nixlore.dev>
References: <478773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478773#issuecomment-3756287522
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [x11_ssh_askpass](https://search.nixos.org/packages?channel=25.11&query=x11_ssh_askpass) package appears to work the same way.

It's controlled by this: https://search.nixos.org/options?channel=25.11&show=programs.ssh.askPassword&query=askpass which defaults to the old one

That in turn is predicated on `enableAskPassword` which defaults to `config.services.xserver.enable` which may not be even true for Wayland users anymore...
