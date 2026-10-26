From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3}: init
Date: Mon, 26 Oct 2026 04:04:50 +0000
Message-ID: <445219.rc4373836453@nixpkgs.nixlore.dev>
In-Reply-To: <445219.patch.88b0cfefc173@nixpkgs.nixlore.dev>
References: <445219@nixpkgs.nixlore.dev> <445219.patch.88b0cfefc173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445219#discussion_r4373836453
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyosmocom/default.nix b/pkgs/development/python-modules/pyosmocom/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Python osmocom core libraries";
> +    homepage = "https://gitea.osmocom.org/osmocom/pyosmocom";
> +    license = lib.licenses.gpl2;
> +    maintainers = with lib.maintainers; [ flokli ];

Please drop myself from here and find someone maintaining this.
