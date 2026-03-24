From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liteparse: init at 1.2.0
Date: Tue, 24 Mar 2026 23:26:33 +0000
Message-ID: <503172.rc2984888589@nixpkgs.nixlore.dev>
In-Reply-To: <503172.patch.ffe209c20b13@nixpkgs.nixlore.dev>
References: <503172@nixpkgs.nixlore.dev> <503172.patch.ffe209c20b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503172#discussion_r2984888589
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = {
> +    description = "Fast and lightweight document parser by LlamaIndex";
> +    homepage = "https://github.com/run-llama/liteparse";
> +    changelog = "https://github.com/run-llama/liteparse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ daspk04 ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.all;
    mainProgram = "lit";
```
