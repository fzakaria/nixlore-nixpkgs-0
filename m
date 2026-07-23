From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmdg: init at 1.05-unstable-2026-06-11
Date: Thu, 23 Jul 2026 21:56:45 +0000
Message-ID: <534958.rc3641636264@nixpkgs.nixlore.dev>
In-Reply-To: <534958.patch.51557f9e30d2@nixpkgs.nixlore.dev>
References: <534958@nixpkgs.nixlore.dev> <534958.patch.51557f9e30d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534958#discussion_r3641636264
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmdg/package.nix b/pkgs/by-name/cm/cmdg/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --prefix PATH : "${
> +        lib.makeBinPath [
> +          lynx
> +          gnupg
> +        ]
> +      }"  \
> +      --set-default PAGER "${lib.getExe less}"  \
> +      --set-default EDITOR "${lib.getExe nano}"

Is there a reason why these need to be set?  I'm no inherently against it, but I don't see any other wrappers that set these in `pkgs/by-name/`.  Is there a particular need for it here?
