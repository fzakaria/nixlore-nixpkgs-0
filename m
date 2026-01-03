From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: Add support for passing credentials
Date: Sat, 03 Jan 2026 09:33:25 +0000
Message-ID: <435886.rc2658824949@nixpkgs.nixlore.dev>
In-Reply-To: <435886.patch.b44f36a96d72@nixpkgs.nixlore.dev>
References: <435886@nixpkgs.nixlore.dev> <435886.patch.b44f36a96d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435886#discussion_r2658824949
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-vm-credentials.nix b/nixos/tests/qemu-vm-credentials.nix
> @@ -0,0 +1,83 @@
> +{
> +  lib,
> +  pkgs,
> +  mechanism ? "fw_cfg",

Why does it still have a default parameter? You call it explicitly in all-tests.nix
