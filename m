From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotip: init at 0.5.0
Date: Thu, 18 Sep 2025 04:39:16 +0000
Message-ID: <443880.rc2357495758@nixpkgs.nixlore.dev>
In-Reply-To: <443880.patch.6c7a5931b7d0@nixpkgs.nixlore.dev>
References: <443880@nixpkgs.nixlore.dev> <443880.patch.6c7a5931b7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443880#discussion_r2357495758
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotip/package.nix b/pkgs/by-name/go/gotip/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Go test interactive picker";
> +    homepage = "git@github.com:lusingander/gotip.git";

```suggestion
    homepage = "https://github.com/lusingander/gotip";
```
