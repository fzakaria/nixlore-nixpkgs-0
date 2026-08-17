From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigeons: init 0.2.1
Date: Mon, 17 Aug 2026 23:09:48 +0000
Message-ID: <553734.rc3799452199@nixpkgs.nixlore.dev>
In-Reply-To: <553734.patch.c4eece51935d@nixpkgs.nixlore.dev>
References: <553734@nixpkgs.nixlore.dev> <553734.patch.c4eece51935d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553734#discussion_r3799452199
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.2.1";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "n0-computer";
> +    repo = "pigeons";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
