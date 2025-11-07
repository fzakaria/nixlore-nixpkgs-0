From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:38:31 +0000
Message-ID: <459543.rc2505189583@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505178986@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505178986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505189583
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -439,6 +441,8 @@ let
>        isIbusEngine = bool;
>        isGutenprint = bool;
>  
> +      type = listOf (enum (attrNames packageTypes));

Could you elaborate more? I'm not sure I understand. If it's got firmware and device driver, that means there's a kernel module and Linux kernel firmware to be loaded in.
