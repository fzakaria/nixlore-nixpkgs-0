From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: backport musl build fix
Date: Thu, 26 Nov 2026 03:50:04 +0000
Message-ID: <592985.c7182063216@nixpkgs.nixlore.dev>
In-Reply-To: <592985@nixpkgs.nixlore.dev>
References: <592985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592985#issuecomment-7182063216
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/m7i8ivdf15ajzmlqh3qbiimbz7v1p9al-musl-sockaddr-cast.patch.drv':
>          specified: sha256-ajubfQXxaVUwiZsT+F6qKs43oDlGgbF4Ajp74BW1m00=
>             got:    sha256-H2DQ7tqQFkEOnSxAtAD0mAOK/6mlIIhabVRUM5voaiw=
> ```

Thanks for catching this! For some reason, my local environment cached the correct result despite the hash mismatch. I've opened a PR to fix this.  #593423
