From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/displayManager: interpolate option paths; improve `defaultSession` error
Date: Tue, 02 Jun 2026 19:56:58 +0000
Message-ID: <527225.rc3344037008@nixpkgs.nixlore.dev>
In-Reply-To: <527225.patch.860db540f81d@nixpkgs.nixlore.dev>
References: <527225@nixpkgs.nixlore.dev> <527225.patch.860db540f81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527225#discussion_r3344037008
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix

Unfortunate that `config, options` shadows the same `config, options` from the outer scope. Tripped me up on the review.
