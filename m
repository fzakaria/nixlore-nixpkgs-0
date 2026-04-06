From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asphalt: init at 2.0.2
Date: Mon, 06 Apr 2026 21:46:57 +0000
Message-ID: <506404.rc3041857889@nixpkgs.nixlore.dev>
In-Reply-To: <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
References: <506404@nixpkgs.nixlore.dev> <506404.patch.2d69846ce83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404#discussion_r3041857889
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asphalt/package.nix b/pkgs/by-name/as/asphalt/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An assets-as-files tool for Roblox";

```suggestion
    description = "Assets-as-files tool for Roblox";
```
