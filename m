From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Fri, 14 Aug 2026 13:45:26 +0000
Message-ID: <548837.rc3784192483@nixpkgs.nixlore.dev>
In-Reply-To: <548837.rc3781942914@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.rc3781942914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3784192483
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
> @@ -0,0 +1,255 @@
> [...]
> +    openFirewall = mkEnableOption "opening the SSTorytime ports in the firewall";
> +
> +    httpPort = mkOption {
> +      type = types.port;
> +      default = 8080;
> +      description = ''
> +        HTTP listen port (redirects to HTTPS).
> +        Passed to {command}`http_server -http`.

Done
