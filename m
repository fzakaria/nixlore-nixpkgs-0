From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix PKCS#11 tests instead of disabling softhsm
Date: Fri, 24 Oct 2025 00:41:55 +0000
Message-ID: <454782.rc2458170658@nixpkgs.nixlore.dev>
In-Reply-To: <454782.patch.aec6faf4d49b@nixpkgs.nixlore.dev>
References: <454782@nixpkgs.nixlore.dev> <454782.patch.aec6faf4d49b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454782#discussion_r2458170658
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -9,18 +9,7 @@ let
>    common = opts: callPackage (import ./common.nix opts) { };
>  
>    # Gets the correct OpenSSH URL for a given version.

nit: "correct" here is probably no longer informative (as, probably, the comment as a whole).
