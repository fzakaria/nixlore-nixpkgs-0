From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Conform to ShellCheck
Date: Sun, 12 Oct 2025 14:41:33 +0000
Message-ID: <451252.rc2424234562@nixpkgs.nixlore.dev>
In-Reply-To: <451252.rc2424171430@nixpkgs.nixlore.dev>
References: <451252@nixpkgs.nixlore.dev> <451252.rc2424171430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451252#discussion_r2424234562
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -513,6 +514,8 @@ in
>        };
>      };
>  
> +    systemd.enableStrictShellChecks = true;

Whoops, that was meant to be set for libvirtd only! Fixed.
