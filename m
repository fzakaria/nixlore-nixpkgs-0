From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.incus: PATH for truenas_incus_ctl not defined
Date: Tue, 14 Oct 2025 11:20:37 +0000
Message-ID: <451914.c3401313191@nixpkgs.nixlore.dev>
In-Reply-To: <451914@nixpkgs.nixlore.dev>
References: <451914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451914#issuecomment-3401313191
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone will need to package it for nixpkgs and then it can be added to https://github.com/NixOS/nixpkgs/blob/cf3f5c4def3c7b5f1fc012b3d839575dbe552d43/nixos/modules/virtualisation/incus.nix#L14

The system path is not used here.
