From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glang: init at 0.2.0
Date: Sat, 25 Oct 2025 08:58:54 +0000
Message-ID: <453737.rc2462676962@nixpkgs.nixlore.dev>
In-Reply-To: <453737.patch.a49f727233c7@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev> <453737.patch.a49f727233c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737#discussion_r2462676962
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glang/package.nix b/pkgs/by-name/gl/glang/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Dog-themed, interpreted programming language for beginners.";

```suggestion
    description = "Dog-themed, interpreted programming language for beginners";
```
