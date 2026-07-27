From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weave: init at 0.3.6
Date: Mon, 27 Jul 2026 08:27:13 +0000
Message-ID: <543667.rc3655519574@nixpkgs.nixlore.dev>
In-Reply-To: <543667.rc3654455925@nixpkgs.nixlore.dev>
References: <543667@nixpkgs.nixlore.dev> <543667.rc3654455925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543667#discussion_r3655519574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weave/package.nix b/pkgs/by-name/we/weave/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

that is the default for rust already
