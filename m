From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Sun, 12 Jul 2026 07:40:49 +0000
Message-ID: <540863.c4950406306@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4950406306
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260712074049.r5ez8qJakMTX8KyhCKgRytxvKQ24zidCdosSv8B466c@z>

i do think it would be better to have specific system dependent options in the same directory as the main modular service (like a convention to have `<init-system name>.nix` for the specific options next to the `service-<name>.nix`
