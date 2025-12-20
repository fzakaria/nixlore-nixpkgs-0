From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Sat, 20 Dec 2025 01:33:10 +0000
Message-ID: <471901.rc2636678576@nixpkgs.nixlore.dev>
In-Reply-To: <471901.rc2632796575@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.rc2632796575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2636678576
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -985,25 +1014,287 @@ rec {
> [...]
> +    };
> +
> +    oracle9x86_64 = {
> +      name = "oracle-9-x86_64";
> +      fullName = "Oracle Linux 9 (x86_64)";
> +      packagesLists = [
> +        (fetchurl {
> +          url = "https://yum.oracle.com/repo/OracleLinux/OL9/baseos/latest/x86_64/repodata/edda5aa6dc1ad233cd5fe29838e535ef959cd291be343844e127e29c290f93ca-primary.xml.gz";

oh the [URL](https://yum.oracle.com/repo/OracleLinux/OL9/baseos/latest/x86_64/repodata/edda5aa6dc1ad233cd5fe29838e535ef959cd291be343844e127e29c290f93ca-primary.xml.gz) disappeared from the [directory listing](https://yum.oracle.com/repo/OracleLinux/OL9/baseos/latest/x86_64/repodata) but it's still accessible. maybe these are long-lived and they just truncate the listing.
