From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Mon, 13 Apr 2026 20:11:06 +0000
Message-ID: <502388.rc3075538045@nixpkgs.nixlore.dev>
In-Reply-To: <502388.patch.5e7cbf669671@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.patch.5e7cbf669671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3075538045
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    avahi # TODO: upstream deprecated OTBR_MDNS=avahi after this release (https://github.com/openthread/ot-br-posix/pull/3240)
> +    systemdLibs
> +    protobuf
> +    jsoncpp
> +    boost
> +    libnetfilter_queue
> +    libnfnetlink
> +    dbus

`bashNonInteractive` is needed here to let `fixupPhase`/`patchShebangs` do their magic on `otbr-firewall`.
