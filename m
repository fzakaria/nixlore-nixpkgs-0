From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: cannot mount /nix/ path into container anymore
Date: Mon, 08 Sep 2025 16:10:11 +0000
Message-ID: <441227.c3267011986@nixpkgs.nixlore.dev>
In-Reply-To: <441227@nixpkgs.nixlore.dev>
References: <441227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441227#issuecomment-3267011986
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @gregorburger,

Thank you for the report! This is a dupe in a special way of https://github.com/NixOS/nixpkgs/issues/412324.

You can check https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3172776919 and the messages that follow. TLDR; is that when nvidia-container-toolkit v1.18.0 gets released we can properly fix this.
