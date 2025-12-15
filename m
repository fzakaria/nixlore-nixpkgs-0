From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 08:43:33 +0000
Message-ID: <470684.rc2618491261@nixpkgs.nixlore.dev>
In-Reply-To: <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2618491261
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "software defined receiver for Wireless-M-Bus with RTL-SDR";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes:
> meta.description must:
> - Be capitalized.
