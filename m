From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 22:00:59 +0000
Message-ID: <471901.rc2632784107@nixpkgs.nixlore.dev>
In-Reply-To: <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.patch.63df4c802040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632784107
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -985,25 +1014,287 @@ rec {
> [...]
> +    };
> +
> +    alma9x86_64 = {
> +      name = "alma-9-x86_64";
> +      fullName = "AlmaLinux 9 (x86_64)";
> +      packagesLists = [
> +        (fetchurl {
> +          url = "https://repo.almalinux.org/almalinux/9/BaseOS/x86_64/os/repodata/e7e7e537062ffd6778b5190b7b6785086efab6647401014d1985c10a0d3de609-primary.xml.gz";

these Alma URLs also seem to be short-lived, but if you look in directories for older releases (e.g. 9.6) they point to a vault (e.g. https://vault.almalinux.org/9.6/BaseOS/x86_64/os/repodata/) that look to be long-lived.
