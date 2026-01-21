From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 18:03:45 +0000
Message-ID: <481927.rc2713737722@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2712994780@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2712994780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713737722
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +        description = ''
> +          Automatic backup of important data to a MinIO instance.
> +
> +          When enabled and properly configured via environment variables,
> +          important data is periodically uploaded to the specified MinIO
> +          instance via cronjob.
> +        '';
> +      };

I opened an issue upstream to switch to something else. https://github.com/mrmn2/PdfDing/issues/241

If everyone agrees I will remove it, @eljamm @imincik
