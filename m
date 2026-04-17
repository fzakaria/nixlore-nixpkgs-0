From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unpackerr: init module
Date: Fri, 17 Apr 2026 16:33:01 +0000
Message-ID: <509954.rc3101801000@nixpkgs.nixlore.dev>
In-Reply-To: <509954.rc3101578170@nixpkgs.nixlore.dev>
References: <509954@nixpkgs.nixlore.dev> <509954.rc3101578170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509954#discussion_r3101801000
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -0,0 +1,125 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ "/var/lib/unpackerr/unpackerr.conf" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "unpackerr";
> +        LogsDirectory = "unpackerr";

Oops, `LogsDirectory` was left from testing.
