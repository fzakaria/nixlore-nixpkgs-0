From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.123.5 -> 2.3.0
Date: Tue, 06 Jan 2026 19:10:25 +0000
Message-ID: <477422.rc2665993451@nixpkgs.nixlore.dev>
In-Reply-To: <477422.rc2665966415@nixpkgs.nixlore.dev>
References: <477422@nixpkgs.nixlore.dev> <477422.rc2665966415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477422#discussion_r2665993451
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -18,20 +18,20 @@
> [...]
>  
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
>      pnpm = pnpm_10;
> -    fetcherVersion = 2;
> -    hash = "sha256-JlW08N9LuwmWqZsXmu4uMAHO0cb8XtOmtER7Bt/Vg8A=";
> +    fetcherVersion = 3;
> +    hash = "sha256-sLBchFVGxxCIidxOtgN8sjXcryHx/zGdcmtuqY3EmfE=";

mmh, do you know why building it locally worked without changing the hash ?

Well it did not rebuild it again actually, that should have helped me know something's up.
