From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 23:03:56 +0000
Message-ID: <471901.rc2632923074@nixpkgs.nixlore.dev>
In-Reply-To: <471901.rc2632849888@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.rc2632849888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632923074
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -985,25 +1014,287 @@ rec {
> [...]
> +      unifiedSystemDir = true;
> +    };
> +
> +    amazon2023x86_64 = {
> +      name = "amazon-2023-x86_64";
> +      fullName = "Amazon Linux 2023 (x86_64)";
> +      packagesList = fetchurl {
> +        url = "https://cdn.amazonlinux.com/al2023/core/guids/6fa961924efb4835a7e8de43c89726dca28a5cf5906f891262d8f78a31ea3aaf/x86_64/repodata/primary.xml.gz";

Yeah, let me do that.
