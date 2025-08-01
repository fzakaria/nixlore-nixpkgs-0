From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uv: init
Date: Fri, 01 Aug 2025 00:35:48 +0000
Message-ID: <429813.c3141745062@nixpkgs.nixlore.dev>
In-Reply-To: <429813@nixpkgs.nixlore.dev>
References: <429813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429813#issuecomment-3141745062
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just enabling nix-ld is not very much and probably to little for a module. We should mention that in the longDescription of the package though.

I still think this should be a NixOS module, though, since `nix-ld` is **required** for `uv` to work on NixOS.  Most of the NixOS users uses a module to enable a program if one is avalible.  Adding it to `uv`'s `longDescription` is fine, but it may be hard for users to discover.

Edit: It looks like someone already encountered [this issue](https://discourse.nixos.org/t/how-can-i-run-uvx/62817/1) recently.
