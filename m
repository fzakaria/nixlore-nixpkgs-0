From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: 9.0.7 -> 9.1.6
Date: Sat, 29 Nov 2025 16:52:34 +0000
Message-ID: <465444.rc2573094689@nixpkgs.nixlore.dev>
In-Reply-To: <465444.patch.a601aca3693b@nixpkgs.nixlore.dev>
References: <465444@nixpkgs.nixlore.dev> <465444.patch.a601aca3693b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465444#discussion_r2573094689
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
> @@ -4,46 +4,50 @@
> [...]
> +  libxcrypt,
>    versionCheckHook,
>  }:
>  
>  rustPlatform.buildRustPackage {
>    pname = "proxmox-auto-install-assistant";
> -  version = "9.0.7";
> +  version = "9.1.1";

There's already `9.1.3` available.
