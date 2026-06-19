From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: fix riscv64-linux build
Date: Fri, 19 Jun 2026 15:53:10 +0000
Message-ID: <533189.rc3443490553@nixpkgs.nixlore.dev>
In-Reply-To: <533189.patch.91c2a7ce8dcf@nixpkgs.nixlore.dev>
References: <533189@nixpkgs.nixlore.dev> <533189.patch.91c2a7ce8dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533189#discussion_r3443490553
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -524,6 +524,27 @@ let
> [...]
> +              "test-inspector-network-content-type"
> +              "test-inspector-network-fetch"
> +              "test-tls-set-default-ca-certificates-append-fetch"
> +              "test-tls-set-default-ca-certificates-reset-fetch"
> +              "test-http2-allow-http1-upgrade-ws"
> +              "test-inspector-invalid-protocol"
> +              "test-inspector-network-websocket"
> +              "test-report-exclude-network"

Ideally, keep lists sorted.
