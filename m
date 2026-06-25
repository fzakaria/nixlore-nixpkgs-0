From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: fix defaultText rendering as plain string
Date: Thu, 25 Jun 2026 16:27:04 +0000
Message-ID: <530765.r4572933384@nixpkgs.nixlore.dev>
In-Reply-To: <530765@nixpkgs.nixlore.dev>
References: <530765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530765#pullrequestreview-4572933384
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `nix-build nixos/release.nix -A nixos-configuration-reference-manpage.x86_64-linux`, the examples are no longer quoted as strings.

Reviewed-by: Stebalien <Stebalien@users.noreply.github.com>
