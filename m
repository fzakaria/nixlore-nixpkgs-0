From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 23 Jan 2026 11:40:38 +0000
Message-ID: <478109.rc2720865966@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2701259657@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2701259657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2720865966
X-GitHub-Login: Ma27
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

Meh, I see.
Can you add a comment to document that, please?
