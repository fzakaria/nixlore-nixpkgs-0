From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Thu, 17 Jul 2025 17:59:18 +0000
Message-ID: <425607.rc2213962640@nixpkgs.nixlore.dev>
In-Reply-To: <425607.patch.184593c9c413@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev> <425607.patch.184593c9c413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#discussion_r2213962640
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro/package.nix b/pkgs/by-name/ki/kiro/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  updateScript = null;
> +
> +  meta = {
> +    description = "The AI IDE for prototype to production built on VSCode";
> +    homepage = "https://kiro.dev";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ ];

After adding yourself to the nixpkgs maintainers list, please add yourself as a maintainer of the package.
