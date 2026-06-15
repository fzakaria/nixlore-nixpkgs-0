From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrobblex: init at 1.5.1
Date: Mon, 15 Jun 2026 05:38:05 +0000
Message-ID: <498179.rc3411237029@nixpkgs.nixlore.dev>
In-Reply-To: <498179.patch.4ecb0b3335e8@nixpkgs.nixlore.dev>
References: <498179@nixpkgs.nixlore.dev> <498179.patch.4ecb0b3335e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498179#discussion_r3411237029
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrobblex/package.nix b/pkgs/by-name/sc/scrobblex/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "scrobblex";
> +  version = "1.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ryck";
> +    repo = "scrobblex";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
