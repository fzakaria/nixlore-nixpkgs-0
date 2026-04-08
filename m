From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Wed, 08 Apr 2026 07:45:24 +0000
Message-ID: <495731.rc3049876747@nixpkgs.nixlore.dev>
In-Reply-To: <495731.rc3048372186@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev> <495731.rc3048372186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#discussion_r3049876747
X-GitHub-Login: flyingpeakock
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

Reduced to 5 seconds
