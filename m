From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various repart image simplifications
Date: Tue, 14 Apr 2026 19:39:33 +0000
Message-ID: <485954.rc3081946331@nixpkgs.nixlore.dev>
In-Reply-To: <485954.rc2751421005@nixpkgs.nixlore.dev>
References: <485954@nixpkgs.nixlore.dev> <485954.rc2751421005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485954#discussion_r3081946331
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
> @@ -74,17 +69,21 @@
> [...]
>      };
>  
> +  nodes.machine = {
> +    system.image.version = "1";
> +  };
> +
> +  # Test that building without a version number works
> +  nodes.without-version = { };

wrote a test now
