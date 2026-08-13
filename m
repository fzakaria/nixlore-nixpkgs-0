From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Thu, 13 Aug 2026 02:05:54 +0000
Message-ID: <509379.rc3771854021@nixpkgs.nixlore.dev>
In-Reply-To: <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3771854021
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260813020554.AEv95GpiyIU2hkn3EhLZP-gwKGiORpc9NyY-Znwk-Vw@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    icu78
> +    libtool
> +    net-snmp
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    fuse

There is currently an ongoing effort to deprecate and remove all use of fuse 2: https://github.com/NixOS/nixpkgs/issues/526161

[There is an upstream PR that adds fuse3 support](https://github.com/LinearTapeFileSystem/ltfs/pull/603), maybe you could use it as a patch?
