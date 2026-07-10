From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambu-studio-open and open-bamboo-networking: init
Date: Fri, 10 Jul 2026 23:01:48 +0000
Message-ID: <539750.rc3562432890@nixpkgs.nixlore.dev>
In-Reply-To: <539750.rc3560036624@nixpkgs.nixlore.dev>
References: <539750@nixpkgs.nixlore.dev> <539750.rc3560036624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539750#discussion_r3562432890
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-bamboo-networking/package.nix b/pkgs/by-name/op/open-bamboo-networking/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    chmod -R u+w $TMPDIR/source/mosquitto-src
> +
> +    cmakeFlagsArray+=(
> +      "-DFETCHCONTENT_SOURCE_DIR_ECLIPSE_MOSQUITTO=$TMPDIR/source/mosquitto-src"
> +    )
> +  '';
> +
> +  meta = {

changelog added
