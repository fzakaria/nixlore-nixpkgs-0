From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homerow: init at 1.5.3
Date: Wed, 17 Dec 2025 06:38:38 +0000
Message-ID: <470905.rc2625788494@nixpkgs.nixlore.dev>
In-Reply-To: <470905.patch.29323bebce97@nixpkgs.nixlore.dev>
References: <470905@nixpkgs.nixlore.dev> <470905.patch.29323bebce97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470905#discussion_r2625788494
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homerow/package.nix b/pkgs/by-name/ho/homerow/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "Homerow";
> +  version = "1.4.1";
> +
> +  src = fetchzip {
> +    extension = "zip";

```suggestion
```
the file already has zip extension, no need for redundancy
