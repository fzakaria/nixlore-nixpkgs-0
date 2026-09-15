From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 0.2.102 -> 0.3.10
Date: Tue, 15 Sep 2026 16:24:52 +0000
Message-ID: <563563.rc4017861142@nixpkgs.nixlore.dev>
In-Reply-To: <563563.patch.2fa76ab9a186@nixpkgs.nixlore.dev>
References: <563563@nixpkgs.nixlore.dev> <563563.patch.2fa76ab9a186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563563#discussion_r4017861142
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
> @@ -24,25 +24,16 @@ let
> [...]
>  
> -  cargoHash = "sha256-w+1JLxvflb8PQqNi5MnxoEcWctuaC6Ux3oNYJzB6oaE=";
> -
> -  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    substituteInPlace binaries/geph5-client/src/vpn/*.sh \
> -      --replace-fail 'PATH=' 'PATH=${binPath}:'
> -
> -    substituteInPlace binaries/geph5-client/src/vpn/linux.rs \

```
+ nftables
+ shadow
- bash
- coreutils
- iptables
```

Not 100% sure...
