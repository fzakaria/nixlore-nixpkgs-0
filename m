From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-top: fix build for gettext 0.25
Date: Fri, 29 Aug 2025 08:10:32 +0000
Message-ID: <436086.rc2309493138@nixpkgs.nixlore.dev>
In-Reply-To: <436086.patch.3dc3043c54f3@nixpkgs.nixlore.dev>
References: <436086@nixpkgs.nixlore.dev> <436086.patch.3dc3043c54f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436086#discussion_r2309493138
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-top/default.nix b/pkgs/applications/virtualization/virt-top/default.nix
> @@ -15,10 +15,14 @@ stdenv.mkDerivation rec {
>  
>    src = fetchgit {
>      url = "git://git.annexia.org/virt-top.git";
> -    rev = "v${version}";
> +    tag = "v${version}";

I get "No route to host" to this git host, and cannot verify that `tag` works. Please revert this line
