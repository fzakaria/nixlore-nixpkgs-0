From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Sat, 03 Oct 2026 18:19:30 +0000
Message-ID: <563730.rc4174297604@nixpkgs.nixlore.dev>
In-Reply-To: <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.patch.feaaaaedcf3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4174297604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  zigDeps = zig.fetchDeps {
> +    inherit (finalAttrs) src pname version;
> +    hash = "sha256-nePZDV4TnFdI20cvhmyRoNi4OG33f+bvRPOE1xbrG4E=";
> +  };
> +
> +  zigBuildFlags = [
> +    "-Dnotify=${boolToString withNotify}"
> +    "-Dstrip=${boolToString withStripDebug}"

Why do we need a flag for notify?
