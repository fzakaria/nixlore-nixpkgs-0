From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yatto: init at 0.18.1
Date: Mon, 29 Sep 2025 07:37:45 +0000
Message-ID: <447026.rc2386988941@nixpkgs.nixlore.dev>
In-Reply-To: <447026.patch.a1f5841e583d@nixpkgs.nixlore.dev>
References: <447026@nixpkgs.nixlore.dev> <447026.patch.a1f5841e583d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447026#discussion_r2386988941
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yatto/package.nix b/pkgs/by-name/ya/yatto/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "yatto";
> +  version = "0.18.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "handlebargh";
> +    repo = "yatto";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jrcaLfM4TdPO5bX6zp3pfo8GG8Aox0ifDj7Xeki9SlI=";

Seems like the hash is `sha256-GI/Q9lI6SqIOSYi5shMKlgegS8WdlWSFsPs7WLCB6Qg=`:
```
error: hash mismatch in fixed-output derivation '/nix/store/c699xxnlqgd1gjixr41zmazg4j2bqf2x-source.drv':
         specified: sha256-jrcaLfM4TdPO5bX6zp3pfo8GG8Aox0ifDj7Xeki9SlI=
            got:    sha256-GI/Q9lI6SqIOSYi5shMKlgegS8WdlWSFsPs7WLCB6Qg=
```
