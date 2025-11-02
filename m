From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sun, 02 Nov 2025 17:04:00 +0000
Message-ID: <452735.r3408872822@nixpkgs.nixlore.dev>
In-Reply-To: <452735@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#pullrequestreview-3408872822
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff looks good, but I feel like this should be added to [the libvirtd module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/libvirtd.nix) directly instead of being separate like this, especially since it just extends it with a `dbus` option. Is there any reason I'm missing why it shouldn't?
