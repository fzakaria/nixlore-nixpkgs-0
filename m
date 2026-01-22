From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Thu, 22 Jan 2026 07:53:49 +0000
Message-ID: <481927.rc2715723151@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2712995692@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2712995692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2715723151
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +
> +    openFirewall = lib.mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Open ports in the firewall for the PdfDing web interface.";
> +    };
> +
> +    installWrapper = mkOption {

removed the option and adding it always
