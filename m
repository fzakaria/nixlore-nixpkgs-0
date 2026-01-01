From: "kirksw" <kirksw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proton-pass-cli: init at 1.3.2
Date: Thu, 01 Jan 2026 19:22:58 +0000
Message-ID: <475464.rc2656563458@nixpkgs.nixlore.dev>
In-Reply-To: <475464.rc2656523254@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev> <475464.rc2656523254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464#discussion_r2656563458
X-GitHub-Login: kirksw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    wrapProgram $out/bin/pass-cli \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          jq
> +          curl
> +        ]
> +      }
> +

Agree that we should merge into your PR (didn't see it when I searched). When I looked at the proton-pass-cli install script it installs jq and curl as required dependencies.
