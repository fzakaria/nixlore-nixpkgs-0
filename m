From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liteparse: init at 1.2.0
Date: Tue, 24 Mar 2026 23:55:44 +0000
Message-ID: <503172.rc2984981935@nixpkgs.nixlore.dev>
In-Reply-To: <503172.rc2984888589@nixpkgs.nixlore.dev>
References: <503172@nixpkgs.nixlore.dev> <503172.rc2984888589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503172#discussion_r2984981935
X-GitHub-Login: daspk04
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

Thanks I have update it
