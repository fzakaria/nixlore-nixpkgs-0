From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] croc: fix passthrough tests [10.4.6 -> 10.4.13]
Date: Thu, 09 Jul 2026 11:57:49 +0000
Message-ID: <539964.rc3551392874@nixpkgs.nixlore.dev>
In-Reply-To: <539964.patch.db275fd72a63@nixpkgs.nixlore.dev>
References: <539964@nixpkgs.nixlore.dev> <539964.patch.db275fd72a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539964#discussion_r3551392874
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/croc.nix b/nixos/tests/croc.nix
> @@ -12,8 +12,8 @@ in
>    meta = with pkgs.lib.maintainers; {
>      maintainers = [
>        equirosa
> -      SuperSandro2000

sandro removed himself in the last update on the package, but forgot the tests. As did I 🥇
