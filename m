From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.3.2 -> 1.4.1; thronectl: init at 0.4.0
Date: Sat, 07 Nov 2026 11:21:53 +0000
Message-ID: <584212.rc4501480677@nixpkgs.nixlore.dev>
In-Reply-To: <584212.rc4501106203@nixpkgs.nixlore.dev>
References: <584212@nixpkgs.nixlore.dev> <584212.rc4501106203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584212#discussion_r4501480677
X-GitHub-Login: TomaSajt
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

I used nix-init to generate most of the boilerplate, but accidentally left description empty. Pushed a change with a proper description.
