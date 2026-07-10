From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torlink: init at 1.4.1
Date: Fri, 10 Jul 2026 21:00:04 +0000
Message-ID: <537974.rc3561968588@nixpkgs.nixlore.dev>
In-Reply-To: <537974@nixpkgs.nixlore.dev>
References: <537974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537974#discussion_r3561968588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torlink/package.nix b/pkgs/by-name/to/torlink/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # ignore-scripts for ip-set broken preinstall
> +  npmFlags = [ "--ignore-scripts" ];
> +
> +  # node-datachannel binary tarball
> +  nodeDatachannelPrebuilt = fetchurl {
> +    url = "https://github.com/murat-dogan/node-datachannel/releases/download/v0.32.3/node-datachannel-v0.32.3-napi-v8-linux-x64.tar.gz";
> +    sha256 = "4092afc9cd594a3326eb1bd823da452b227b742ea8222689b2cea6f7344cf67a";
> +  };

We should compile that from source if possible
