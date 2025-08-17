From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tukai: init at 0.2.3
Date: Sun, 17 Aug 2025 21:26:16 +0000
Message-ID: <434554.rc2281026534@nixpkgs.nixlore.dev>
In-Reply-To: <434554.patch.62674262590c@nixpkgs.nixlore.dev>
References: <434554@nixpkgs.nixlore.dev> <434554.patch.62674262590c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434554#discussion_r2281026534
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tukai/package.nix b/pkgs/by-name/tu/tukai/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tukai";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "hlsxx";
> +    repo = "tukai";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
