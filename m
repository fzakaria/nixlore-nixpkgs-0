From: "Mahdi-zarei" <Mahdi-zarei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.3.2 -> 1.4.1; thronectl: init at 0.4.0
Date: Sat, 07 Nov 2026 09:26:40 +0000
Message-ID: <584212.rc4501106203@nixpkgs.nixlore.dev>
In-Reply-To: <584212.patch.4675088df09b@nixpkgs.nixlore.dev>
References: <584212@nixpkgs.nixlore.dev> <584212.patch.4675088df09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584212#discussion_r4501106203
X-GitHub-Login: Mahdi-zarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thronectl/package.nix b/pkgs/by-name/th/thronectl/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "";

I think "Command line interface to remotely control Throne" would be a nice description here.
