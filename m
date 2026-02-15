From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flux9s: init at 0.7.2
Date: Sun, 15 Feb 2026 21:17:43 +0000
Message-ID: <488410.rc2809972378@nixpkgs.nixlore.dev>
In-Reply-To: <488410.patch.bb61703a4ce8@nixpkgs.nixlore.dev>
References: <488410@nixpkgs.nixlore.dev> <488410.patch.bb61703a4ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488410#discussion_r2809972378
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux9s/package.nix b/pkgs/by-name/fl/flux9s/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "version";
> +
> +  meta = {
> +    description = "A K9s-inspired terminal UI for monitoring Flux GitOps resources in real-time.";

Please see docs on `meta.description`: https://github.com/NixOS/nixpkgs/blob/7f042bb2c10be30ec2b3f096bdc5fa47f3127f00/pkgs/README.md#meta-attributes


```suggestion
    description = "K9s-inspired terminal UI for monitoring Flux GitOps resources in real-time";
```
