From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: add bash to buildInputs
Date: Wed, 17 Jun 2026 16:28:33 +0000
Message-ID: <532372.rc3429836767@nixpkgs.nixlore.dev>
In-Reply-To: <532372.rc3426365567@nixpkgs.nixlore.dev>
References: <532372@nixpkgs.nixlore.dev> <532372.rc3426365567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532372#discussion_r3429836767
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth/package.nix b/pkgs/by-name/pl/plymouth/package.nix
> @@ -20,6 +20,7 @@
>    systemd,
>    xkeyboard-config,
>    fontconfig,
> +  bash,

Thanks for the review, I wasn't aware of `bashNonInteractive`.
