From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyMediaManager: init at 5.3.2
Date: Mon, 31 Aug 2026 13:07:13 +0000
Message-ID: <543024.rc3894713607@nixpkgs.nixlore.dev>
In-Reply-To: <543024.rc3833057860@nixpkgs.nixlore.dev>
References: <543024@nixpkgs.nixlore.dev> <543024.rc3833057860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543024#discussion_r3894713607
X-GitHub-Login: gamebeaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    "aarch64-linux" = {
> +      arch = "arm64";
> +      binaryname = "tinyMediaManager-arm";
> +    };
> +  };
> +
> +  # Select the source based on the current system
> +  sysSrc =

i can't rename it to src as later there is a variable already named src.
