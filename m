From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liteparse: 1.5.3 -> 2.8.0
Date: Fri, 31 Jul 2026 11:17:56 +0000
Message-ID: <545013.rc3690043234@nixpkgs.nixlore.dev>
In-Reply-To: <545013.patch.be5fab7fd396@nixpkgs.nixlore.dev>
References: <545013@nixpkgs.nixlore.dev> <545013.patch.be5fab7fd396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545013#discussion_r3690043234
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
> @@ -1,50 +1,155 @@
> [...]
>  
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
>      description = "Fast and lightweight document parser by LlamaIndex";
>      homepage = "https://github.com/run-llama/liteparse";
> -    changelog = "https://github.com/run-llama/liteparse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/run-llama/liteparse/releases/tag/crates-v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/run-llama/liteparse/releases/tag/${finalAttrs.src.tag}";
```
