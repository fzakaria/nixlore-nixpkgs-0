From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove Profpatsch from most teams & maintainer fields
Date: Wed, 01 Apr 2026 20:01:22 +0000
Message-ID: <505770.rc3024348954@nixpkgs.nixlore.dev>
In-Reply-To: <505770.patch.257f122e3d3a@nixpkgs.nixlore.dev>
References: <505770@nixpkgs.nixlore.dev> <505770.patch.257f122e3d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505770#discussion_r3024348954
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -274745,7 +274745,6 @@ self: {
>        description = "Wiki using happstack, git or darcs, and pandoc";
>        license = "GPL";
>        maintainers = [
> -        lib.maintainers.Profpatsch

You missed the actual configuration file that declares this.
