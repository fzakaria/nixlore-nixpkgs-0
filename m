From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Mon, 01 Jun 2026 20:19:42 +0000
Message-ID: <509954.rc3336913667@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3315404207@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3315404207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3336913667
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +      settings = mkOption {
> +        type = configFormat.type;
> +        default = {
> +          # Config needs to be non-empty, otherwise unpackerr
> +          # crashes. debug=false is the default value.
> +          debug = false;
> +        };

Yeah, I don't get the crash anymore. It might have been a different problem.
