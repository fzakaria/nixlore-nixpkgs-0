From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: backport musl build fix
Date: Thu, 26 Nov 2026 00:25:28 +0000
Message-ID: <592985.c7178740527@nixpkgs.nixlore.dev>
In-Reply-To: <592985@nixpkgs.nixlore.dev>
References: <592985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592985#issuecomment-7178740527
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build -A dbus-broker
these 2 derivations will be built:
  /nix/store/m7i8ivdf15ajzmlqh3qbiimbz7v1p9al-musl-sockaddr-cast.patch.drv
  /nix/store/g1vmnrzqqm0va2p8q3s6i31lw2mkawvw-dbus-broker-37.drv
musl-sockaddr-cast.patch-x86_64-linux> building '/nix/store/m7i8ivdf15ajzmlqh3qbiimbz7v1p9al-musl-sockaddr-cast.patch.drv'
musl-sockaddr-cast.patch-x86_64-linux>
musl-sockaddr-cast.patch-x86_64-linux> trying https://github.com/bus1/dbus-broker/commit/bde3440958114694a20dae6a2e95f1f99e917c2e.patch
musl-sockaddr-cast.patch-x86_64-linux>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
musl-sockaddr-cast.patch-x86_64-linux>                                  Dload  Upload  Total   Spent   Left   Speed
musl-sockaddr-cast.patch-x86_64-linux>
musl-sockaddr-cast.patch-x86_64-linux>   0      0   0      0   0      0      0      0                              0
musl-sockaddr-cast.patch-x86_64-linux> 100   1970 100   1970   0      0  26140      0                              0
musl-sockaddr-cast.patch-x86_64-linux> 100   1970 100   1970   0      0  26134      0                              0
musl-sockaddr-cast.patch-x86_64-linux> 100   1970 100   1970   0      0  26128      0                              0
error: hash mismatch in fixed-output derivation '/nix/store/m7i8ivdf15ajzmlqh3qbiimbz7v1p9al-musl-sockaddr-cast.patch.drv':
         specified: sha256-ajubfQXxaVUwiZsT+F6qKs43oDlGgbF4Ajp74BW1m00=
            got:    sha256-H2DQ7tqQFkEOnSxAtAD0mAOK/6mlIIhabVRUM5voaiw=
```
