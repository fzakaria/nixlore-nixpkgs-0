From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 23 Nov 2025 09:09:15 +0000
Message-ID: <445672.rc2553895370@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2373772883@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2373772883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2553895370
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  libiserv,
> +  network,
> +}:
> +mkDerivation {
> +  pname = "iserv-proxy";
> +  version = "9.3";
> +
> +  # https://github.com/stable-haskell/iserv-proxy/pull/1

Should probably talk to the stable haskell/haskell.nix folks what the state is there, but given that haskell.nix depends on it in some capacity, I'm not worried it will go away suddenly?
