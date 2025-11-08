From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-freeze: Init at 0.2.2
Date: Sat, 08 Nov 2025 23:32:09 +0000
Message-ID: <455648.rc2507359686@nixpkgs.nixlore.dev>
In-Reply-To: <455648.rc2470284950@nixpkgs.nixlore.dev>
References: <455648@nixpkgs.nixlore.dev> <455648.rc2470284950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455648#discussion_r2507359686
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-freeze/package.nix b/pkgs/by-name/go/go-freeze/package.nix

Not sure what hook I was using before, but for what ever reason `installHook` seems to be ignored because it's now installed as `freeze` instead of `go-freeze` on my device :-\

Not an issue for me, but will be an issue for anyone who's already installed `pkgs.freeze`

> Edit; `installPhase` gets triggered...  but that doesn't have a `$out/bin` or even `$out` path :-/
>
> I had to go spelunking in `pkgs/build-support/go/module.nix` to find (maybe re-find as it has been a bit) that `postInstall` is where `$out/bin` exists :tada:
