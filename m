From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfpool: init at 1.2.0
Date: Sun, 19 Apr 2026 21:23:42 +0000
Message-ID: <509048.rc3107529704@nixpkgs.nixlore.dev>
In-Reply-To: <509048.patch.033e82448a28@nixpkgs.nixlore.dev>
References: <509048@nixpkgs.nixlore.dev> <509048.patch.033e82448a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509048#discussion_r3107529704
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "Surfpool is where developers start their Solana journey.";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes 

must not end in period
