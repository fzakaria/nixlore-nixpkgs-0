From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Tue, 14 Apr 2026 17:36:41 +0000
Message-ID: <502388.rc3081321710@nixpkgs.nixlore.dev>
In-Reply-To: <502388.rc3075534814@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.rc3075534814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3081321710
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

Thanks.  This has to go to `buildInputs`, though, as it is a runtime dependency and otherwise the shebang won't be fixed.
