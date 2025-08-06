From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ckb: init at 0.202.0
Date: Wed, 06 Aug 2025 02:59:56 +0000
Message-ID: <430842.rc2255747069@nixpkgs.nixlore.dev>
In-Reply-To: <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
References: <430842@nixpkgs.nixlore.dev> <430842.patch.ecbf80d159ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430842#discussion_r2255747069
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ck/ckb/package.nix b/pkgs/by-name/ck/ckb/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "The Nervos CKB is a public permissionless blockchain, and the layer 1 of Nervos network.";
> +    homepage = "https://www.nervos.org/";

```suggestion
    homepage = "https://www.nervos.org/";
    downloadPage = "https://github.com/nervosnetwork/ckb";
    changelog = "https://github.com/nervosnetwork/ckb/releases/tag/v${finalAttrs.version}";
```
