From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: 9.0.7 -> 9.1.6
Date: Sat, 29 Nov 2025 16:50:41 +0000
Message-ID: <465444.rc2573093731@nixpkgs.nixlore.dev>
In-Reply-To: <465444.patch.a601aca3693b@nixpkgs.nixlore.dev>
References: <465444@nixpkgs.nixlore.dev> <465444.patch.a601aca3693b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465444#discussion_r2573093731
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix b/pkgs/by-name/pr/proxmox-auto-install-assistant/package.nix
> @@ -4,46 +4,50 @@
> [...]
>  
>    postFixup = ''
> -    # these libraries are not actually necessary, only linked in by cargo
> -    # through crate dependencies (unfortunately)
> -    patchelf \
> -      --remove-needed libcrypto.so.3 \
> -      --remove-needed libssl.so.3 \
> -      $out/bin/proxmox-auto-install-assistant

`libssl.so.3` should still not be necessary?
