From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira-mp: init at 0.1.0-unstable-2025-06-10
Date: Tue, 04 Nov 2025 00:09:11 +0000
Message-ID: <428178.rc2488212083@nixpkgs.nixlore.dev>
In-Reply-To: <428178.patch.20b47638b46c@nixpkgs.nixlore.dev>
References: <428178@nixpkgs.nixlore.dev> <428178.patch.20b47638b46c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428178#discussion_r2488212083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira-mp/package.nix b/pkgs/by-name/ph/phira-mp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "phira-mp";
> +  # 0.1.0 does not build because the time crate is too old and is incompatible with Rust 1.80.0 or later.
> +  version = "0.1.0-unstable-2025-06-10";
> +
> +  src = fetchFromGitHub {
> +    owner = "TeamFlos";
> +    repo = "phira-mp";
> +    rev = "30b481117af8d17cbfcca88de460e4a407a4cb67"; # tag = "v${finalAttrs.version}";

```suggestion
    rev = "30b481117af8d17cbfcca88de460e4a407a4cb67";
```
