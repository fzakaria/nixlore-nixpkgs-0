From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sat, 10 Jan 2026 07:08:27 +0000
Message-ID: <466473.c3731996553@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3731996553
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add an assertion for this instead?

This is an option I embarassingly haven't considered; but even so, isn't it best for nixos modules to work without hassle if the possibility of the logic failing is very low or zero?
