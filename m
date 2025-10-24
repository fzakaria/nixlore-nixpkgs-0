From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 21:24:33 +0000
Message-ID: <445672.rc2462013291@nixpkgs.nixlore.dev>
In-Reply-To: <445672.r3378882857@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.r3378882857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2462013291
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/iserv-proxy/default.nix b/pkgs/development/tools/haskell/iserv-proxy/default.nix
> @@ -0,0 +1,53 @@
> +{

Maybe note in this file that the list of (non core) dependencies needs to be kept in sync with the noExternalInterpreter thingy in configuration-nix.nix
