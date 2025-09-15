From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Mon, 15 Sep 2025 09:02:38 +0000
Message-ID: <434658.rc2348331678@nixpkgs.nixlore.dev>
In-Reply-To: <434658.patch.8d367a5f2b3c@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev> <434658.patch.8d367a5f2b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2348331678
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1422,6 +1422,7 @@
>    ./services/printing/cups-pdf.nix
>    ./services/printing/cupsd.nix
>    ./services/printing/ipp-usb.nix
> +  ./services/profiling/pyroscope.nix

Instead of creating an entire new sub-directory, it might make more sense to add this to `services/monitoring`
