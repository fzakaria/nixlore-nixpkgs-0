From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/userborn: introduce config.services.userborn.static mode
Date: Sat, 29 Nov 2025 22:06:25 +0000
Message-ID: <465906.c3591978734@nixpkgs.nixlore.dev>
In-Reply-To: <465906@nixpkgs.nixlore.dev>
References: <465906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465906#issuecomment-3591978734
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, by "embedded appliance-style applications" I mean systems that don't use NixOS generations **at all**. We're currently doing this for application VMs that are built with raw `nix build` and are *entirely* stateless.

What would be a good assertion for "generations / typical nixos management aren't used"?

Yeah, I thought about `static` being an alternative name, will rename.
