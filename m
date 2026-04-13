From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Mon, 13 Apr 2026 20:10:26 +0000
Message-ID: <502388.rc3075534814@nixpkgs.nixlore.dev>
In-Reply-To: <502388.patch.5e7cbf669671@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.patch.5e7cbf669671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3075534814
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  dbus,
> +  protobuf,
> +  jsoncpp,
> +  boost,
> +  libnetfilter_queue,
> +  libnfnetlink,
> +  nodejs,
> +  buildNpmPackage,

Please add `bashNonInteractive` for `otbr-firewall`.
