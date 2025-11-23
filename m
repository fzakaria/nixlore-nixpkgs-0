From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_wizard-engine:_init_at_25=CE=B2.2881?=
Date: Sun, 23 Nov 2025 03:50:34 +0000
Message-ID: <443895.rc2553751880@nixpkgs.nixlore.dev>
In-Reply-To: <443895.patch.e1b091919fe1@nixpkgs.nixlore.dev>
References: <443895@nixpkgs.nixlore.dev> <443895.patch.e1b091919fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443895#discussion_r2553751880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wizard-engine/package.nix b/pkgs/by-name/wi/wizard-engine/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        mv bin/wizeng.x86-64-linux $out/bin/wizeng
> +        runHook postInstall
> +      ''
> +    else
> +      ''
> +        runHook preInstall
> +        mkdir -p $out/bin
> +        mv bin/wizeng.jvm.jar $out/bin/wizeng.jvm.jar

Is that an executable? If not, it does not belong here
