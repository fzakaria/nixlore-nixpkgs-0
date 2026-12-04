From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adbtop: init at 0.2.0
Date: Fri, 04 Dec 2026 15:57:44 +0000
Message-ID: <588515.rc4802222173@nixpkgs.nixlore.dev>
In-Reply-To: <588515.patch.e7f5737efc8f@nixpkgs.nixlore.dev>
References: <588515@nixpkgs.nixlore.dev> <588515.patch.e7f5737efc8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588515#discussion_r4802222173
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbtop/package.nix b/pkgs/by-name/ad/adbtop/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Live performance for Android apps, in your terminal and your CI";
> +    homepage = "https://github.com/aabolfazl/adbtop";
> +    changelog = "https://github.com/aabolfazl/adbtop/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/aabolfazl/adbtop/releases/tag/v${finalAttrs.version}";
```
