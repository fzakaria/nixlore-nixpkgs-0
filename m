From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpris-discord-rpc: rename to music-discord-rpc
Date: Sat, 13 Sep 2025 19:47:58 +0000
Message-ID: <442666.rc2346920323@nixpkgs.nixlore.dev>
In-Reply-To: <442666.patch.d7365a3e3544@nixpkgs.nixlore.dev>
References: <442666@nixpkgs.nixlore.dev> <442666.patch.d7365a3e3544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442666#discussion_r2346920323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-discord-rpc/package.nix b/pkgs/by-name/mu/music-discord-rpc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildInputs = [
> +    dbus
> +    openssl
> +  ];
> +
> +  postInstall = ''
> +    mkdir --parents $out/etc/systemd/user
> +    substitute $src/music-discord-rpc.service $out/etc/systemd/user/music-discord-rpc.service \

```suggestion
    substitute music-discord-rpc.service $out/etc/systemd/user/music-discord-rpc.service \
```
otherwise patches do not apply
