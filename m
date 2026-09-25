From: "kalmenn" <kalmenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails to display `systemd.services` when sub-options have no defined value
Date: Fri, 25 Sep 2026 05:39:09 +0000
Message-ID: <453165.c5827414710@nixpkgs.nixlore.dev>
In-Reply-To: <453165@nixpkgs.nixlore.dev>
References: <453165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453165#issuecomment-5827414710
X-GitHub-Login: kalmenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That being said, it does feel weird that all of the options in `nixos/lib/systemd-unit-options.nix` have default values, but not these two.

https://github.com/NixOS/nixpkgs/blob/ffb2a6e0dff68963e611c93905c7758970c4dbdf/nixos/lib/systemd-unit-options.nix#L288-L304
