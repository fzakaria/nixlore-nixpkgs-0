From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal_0_17: fix repo, use finalAttrs, use __structuredAttrs
Date: Fri, 08 May 2026 00:33:06 +0000
Message-ID: <517812.rc3205469458@nixpkgs.nixlore.dev>
In-Reply-To: <517812.patch.eef66bb462ac@nixpkgs.nixlore.dev>
References: <517812@nixpkgs.nixlore.dev> <517812.patch.eef66bb462ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517812#discussion_r3205469458
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarshal_0_17/package.nix b/pkgs/by-name/re/remarshal_0_17/package.nix
> @@ -62,11 +64,11 @@ pythonPackages.buildPythonApplication rec {
>    # nixpkgs-update: no auto update
>  
>    meta = {
> -    changelog = "https://github.com/remarshal-project/remarshal/releases/tag/v${version}";
> +    changelog = "https://github.com/remarshal-project/remarshal/releases/tag/v${finalAttrs.version}";
>      description = "Convert between TOML, YAML and JSON";
>      license = lib.licenses.mit;
>      homepage = "https://github.com/dbohdan/remarshal";

```suggestion
    homepage = "https://github.com/remarshal-project/remarshal";
```
