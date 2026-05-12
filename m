From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthly: move to earthbuild 0.8.17
Date: Tue, 12 May 2026 08:15:45 +0000
Message-ID: <463269.rc3224790329@nixpkgs.nixlore.dev>
In-Reply-To: <463269.patch.5209fd4a8974@nixpkgs.nixlore.dev>
References: <463269@nixpkgs.nixlore.dev> <463269.patch.5209fd4a8974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463269#discussion_r3224790329
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earthbuild/package.nix b/pkgs/by-name/ea/earthbuild/package.nix
> @@ -4,24 +4,26 @@
> [...]
> +    hash = "sha256-ATdNA9KjAXsxMiez3AF6TxK7OujNDABY8jB6hXeSNpc=";
>    };
>  
> -  vendorHash = "sha256-kEgg7zrT69X4yrsGtLyvnrGQ7+sXaEzdqd4Fz7rpFyg=";
> +  vendorHash = "sha256-49FWzLHEbgwWOXT1uPshdY5risFHInA541Mfhu7v08A=";
> +
> +  # when true, just one subPackage is built even though two are listed
> +  __structuredAttrs = false;

does anyone have any idea how to solve this? nixpkgs-vet requires setting this to true, but once I do that, only the first subPackage from the list is built 🤔
