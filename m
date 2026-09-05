From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoinks: init at 0.3.1
Date: Sat, 05 Sep 2026 15:58:51 +0000
Message-ID: <560213.rc3941172628@nixpkgs.nixlore.dev>
In-Reply-To: <560213.patch.a62d46f0aef8@nixpkgs.nixlore.dev>
References: <560213@nixpkgs.nixlore.dev> <560213.patch.a62d46f0aef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560213#discussion_r3941172628
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yoinks/package.nix b/pkgs/by-name/yo/yoinks/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  env.FFMPEG_BIN = "${lib.getExe ffmpeg}";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;

afaik this is just under the version
