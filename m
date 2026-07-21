From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tine: init at 0.6.2
Date: Tue, 21 Jul 2026 15:32:09 +0000
Message-ID: <544077.rc3623479859@nixpkgs.nixlore.dev>
In-Reply-To: <544077.patch.a8add3580ccd@nixpkgs.nixlore.dev>
References: <544077@nixpkgs.nixlore.dev> <544077.patch.a8add3580ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077#discussion_r3623479859
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine/package.nix b/pkgs/by-name/ti/tine/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tine";
> +  version = "0.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "martinkoutecky";
> +    repo = "tine";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
This is the preferred pattern.
