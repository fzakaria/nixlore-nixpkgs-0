From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Add dataDir options
Date: Wed, 29 Jul 2026 14:24:43 +0000
Message-ID: <529250.c5119076154@nixpkgs.nixlore.dev>
In-Reply-To: <529250@nixpkgs.nixlore.dev>
References: <529250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529250#issuecomment-5119076154
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of complexity for what should be a bind mount on top of the `StateDirectory`, that systemd handles oh so well.
