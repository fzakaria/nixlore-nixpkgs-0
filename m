From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 06 Apr 2026 14:55:28 +0000
Message-ID: <506976.rc3040061256@nixpkgs.nixlore.dev>
In-Reply-To: <506976.rc3039481429@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.rc3039481429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r3040061256
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/state.nix b/nixos/modules/services/continuous-integration/gradient/state.nix
> @@ -0,0 +1,406 @@
> [...]
> +          description = "Hostname or IP address of the server";
> +        };
> +
> +        port = mkOption {
> +          type = types.int;
> +          default = 22;
> +          description = "SSH port of the server";
> +        };

this is which port to connect to the server: "SSH port of the server" (the server you are configuring to connect to)
