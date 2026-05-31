From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set cap_sys_nice capability
Date: Sun, 31 May 2026 01:54:17 +0000
Message-ID: <507419.c4585418052@nixpkgs.nixlore.dev>
In-Reply-To: <507419@nixpkgs.nixlore.dev>
References: <507419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507419#issuecomment-4585418052
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this should be reverted tbc, but fyi it caused a regression in that the security wrapper drops TZDIR https://github.com/NixOS/nixpkgs/issues/526193
