From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Tue, 07 Apr 2026 23:20:50 +0000
Message-ID: <495731.rc3048372186@nixpkgs.nixlore.dev>
In-Reply-To: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3048372186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qbit-manage.nix b/nixos/tests/qbit-manage.nix
> @@ -0,0 +1,91 @@
> [...]
> +            };
> +
> +            webServer = {
> +              enable = true;
> +              port = webUIPort;
> +            };
> +
> +            commands.startupDelay = 30; # Allow time for qBittorrent to start

Does it really take 30 seconds?
