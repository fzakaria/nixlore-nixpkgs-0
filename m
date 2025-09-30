From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdadm: 4.3 -> 4.4
Date: Tue, 30 Sep 2025 22:41:24 +0000
Message-ID: <438382.rc2392987881@nixpkgs.nixlore.dev>
In-Reply-To: <438382.patch.80ef20e21030@nixpkgs.nixlore.dev>
References: <438382@nixpkgs.nixlore.dev> <438382.patch.80ef20e21030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438382#discussion_r2392987881
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdadm4/package.nix b/pkgs/by-name/md/mdadm4/package.nix
> @@ -80,6 +77,11 @@ stdenv.mkDerivation rec {
>      grep -r $out $out/bin && false || true
>    '';
>  
> +  passthru.updateScript = gitUpdater {

As long as we're adding to passthru, mind adding the two `nixosTests` here to `passthru.tests`?
