From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: add service
Date: Sat, 11 Apr 2026 07:03:04 +0000
Message-ID: <506504.rc3067721044@nixpkgs.nixlore.dev>
In-Reply-To: <506504.rc3056422493@nixpkgs.nixlore.dev>
References: <506504@nixpkgs.nixlore.dev> <506504.rc3056422493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506504#discussion_r3067721044
X-GitHub-Login: rolfschr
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

Adapted. I linked to https://github.com/geoserver/geoserver/blob/main/src/release/bin/startup.sh in the option description and mentioned the env var(s).
