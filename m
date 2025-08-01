From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Fri, 01 Aug 2025 16:59:11 +0000
Message-ID: <430136.rc2248445886@nixpkgs.nixlore.dev>
In-Reply-To: <430136.rc2248245589@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev> <430136.rc2248245589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#discussion_r2248445886
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conman/package.nix b/pkgs/by-name/co/conman/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    maintainers = with lib.maintainers; [
> +      frantathefranta
> +    ];
> +  };
> +

Changed, hopefully the new approach is better. Also I was unaware of `lib.platforms.linux`, thanks for letting me know.
