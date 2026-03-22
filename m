From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2,grub2_{efi,ieee1275,light,pvgrub_image,xen,xen_pvh}: migrate to by-name
Date: Sun, 22 Mar 2026 23:22:29 +0000
Message-ID: <502332.rc2972258944@nixpkgs.nixlore.dev>
In-Reply-To: <502332.patch.57c9bf43e2db@nixpkgs.nixlore.dev>
References: <502332@nixpkgs.nixlore.dev> <502332.patch.57c9bf43e2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502332#discussion_r2972258944
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2_pvgrub_image/package.nix b/pkgs/by-name/gr/grub2_pvgrub_image/package.nix
> @@ -0,0 +1,7 @@
> +{
> +  grub2,
> +}:
> +
> +grub2.override {
> +  xenSupport = true;
> +}

pvgrub_image is an override against pvhgrub_image, not grub.
