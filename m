From: "alvr" <alvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Tue, 21 Jul 2026 10:06:08 +0000
Message-ID: <540077.rc3621201450@nixpkgs.nixlore.dev>
In-Reply-To: <540077.rc3611190057@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.rc3611190057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3621201450
X-GitHub-Login: alvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,283 @@
> [...]
> +      // cfg.environment;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = lib.getExe cfg.package;
> +        User = cfg.user;
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.dataDir;

Done! I added your change. Thanks!
