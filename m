From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-enso-os-greeter: drop
Date: Sun, 19 Jul 2026 12:39:03 +0000
Message-ID: <543492.rc3610563238@nixpkgs.nixlore.dev>
In-Reply-To: <543492.rc3610537264@nixpkgs.nixlore.dev>
References: <543492@nixpkgs.nixlore.dev> <543492.rc3610537264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543492#discussion_r3610563238
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix

Perhaps a `mkRemovedOptionModule` in the imports of  `nixos/modules/services/x11/display-managers/default.nix`?
