From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-required-mounts: fix infinite recursion with userborn
Date: Sun, 08 Feb 2026 18:52:26 +0000
Message-ID: <488199.c3867956318@nixpkgs.nixlore.dev>
In-Reply-To: <488199@nixpkgs.nixlore.dev>
References: <488199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488199#issuecomment-3867956318
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah... As a hotfix, let's remove the `config.systemd.tmpfiles.settings` and set `unsafeFollowSymlinks = true` for the preset? P.S. @ConnorBaker Sorry I wasn't around to review https://github.com/NixOS/nixpkgs/pull/426280 https://github.com/nixos/nixpkgs/commit/0b47ed1b35e2a894f4ace1d2280220fca4a9ad2c, and thanks for having kept hand on the pulse in the first place...
