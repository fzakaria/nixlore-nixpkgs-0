From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: add service
Date: Thu, 09 Apr 2026 08:18:00 +0000
Message-ID: <506504.rc3056422493@nixpkgs.nixlore.dev>
In-Reply-To: <506504.patch.d7d79e8e871b@nixpkgs.nixlore.dev>
References: <506504@nixpkgs.nixlore.dev> <506504.patch.d7d79e8e871b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506504#discussion_r3056422493
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/geoserver.nix b/nixos/modules/services/web-apps/geoserver.nix
> @@ -0,0 +1,81 @@
> [...]
> +        default = "geoserver";
> +        description = "The user's group.";
> +      };
> +
> +      jvmOpts = mkOption {
> +        type = types.lines;
> +        default = "";
> +        description = "Any options passed to the JVM.";

Maybe we can be more precise and say that the options will be passed to JAVA_OPTS ? same thing for JETTY_OPTS below. If we have a link to their geoserver documentation, it's even better (but I didn't really find something relevant, apart from https://docs.geoserver.org/latest/en/user/installation/linux.html).
