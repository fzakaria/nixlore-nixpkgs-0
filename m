From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Sat, 20 Dec 2025 02:56:46 +0000
Message-ID: <471901.rc2636731941@nixpkgs.nixlore.dev>
In-Reply-To: <471901.rc2632768555@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.rc2632768555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2636731941
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -985,25 +1014,287 @@ rec {
> [...]
> +    };
> +
> +    centosStream9x86_64 = {
> +      name = "centos-stream-9-x86_64";
> +      fullName = "CentOS Stream 9 (x86_64)";
> +      packagesLists = [
> +        (fetchurl {
> +          url = "https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os/repodata/737e7bb91d5464e0cc258ff5ae5070a00d682c39fc2de0b9b55df671022ba732-primary.xml.gz";

If you're telling me I need to drop it to get the ✅ I'll do it, but I'd still like to keep it if I can with some sort of update schedule.
