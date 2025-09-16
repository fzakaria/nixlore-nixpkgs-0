From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pyroscope: init
Date: Tue, 16 Sep 2025 21:17:54 +0000
Message-ID: <434658.rc2353681152@nixpkgs.nixlore.dev>
In-Reply-To: <434658.rc2348331678@nixpkgs.nixlore.dev>
References: <434658@nixpkgs.nixlore.dev> <434658.rc2348331678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434658#discussion_r2353681152
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1422,6 +1422,7 @@
>    ./services/printing/cups-pdf.nix
>    ./services/printing/cupsd.nix
>    ./services/printing/ipp-usb.nix
> +  ./services/profiling/pyroscope.nix

I spent at least 10 minutes trying to find something like that when making this module and I still missed it :laughing: Thanks for pointing this out.

Resolved in d1d2436779a93d96e9dae2ba46c79f52865bb543
