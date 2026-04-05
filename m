From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lstk: init at 0.5.7
Date: Sun, 05 Apr 2026 16:41:02 +0000
Message-ID: <499495.rc3037076839@nixpkgs.nixlore.dev>
In-Reply-To: <499495.patch.2cc910e4005c@nixpkgs.nixlore.dev>
References: <499495@nixpkgs.nixlore.dev> <499495.patch.2cc910e4005c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499495#discussion_r3037076839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lstk/package.nix b/pkgs/by-name/ls/lstk/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  vendorHash = "sha256-eA4pJQuLOE3qA93jwUe48KmaN06uXmTUUaKssaKaDAY=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  excludedPackages = "test/integration";
> +
> +  __darwinAllowLocalNetworking = true;

```suggestion
  excludedPackages = "test/integration";

  __darwinAllowLocalNetworking = true;

  passthru.updateScript = nix-update-script { };
```
