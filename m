From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 27 Jan 2026 15:34:37 +0000
Message-ID: <478109.rc2732599117@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2701259657@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2701259657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2732599117
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/test-containers-bittorrent.nix b/nixos/tests/test-containers-bittorrent.nix
> @@ -0,0 +1,210 @@
> [...]
> +  # Some random file to serve.
> +  file = hostPkgs.hello.src;
> +
> +  internalRouterAddress = "192.168.3.1";
> +  internalClient1Address = "192.168.3.2";
> +  externalRouterAddress = "80.100.100.1";
> +  externalClient2Address = "80.100.100.2";
> +  externalTrackerAddress = "80.100.100.3";

Good idea, done.
