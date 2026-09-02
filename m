From: "gamebeaker" <gamebeaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyMediaManager: init at 5.3.2
Date: Wed, 02 Sep 2026 12:06:54 +0000
Message-ID: <543024.rc3913883708@nixpkgs.nixlore.dev>
In-Reply-To: <543024.rc3833057860@nixpkgs.nixlore.dev>
References: <543024@nixpkgs.nixlore.dev> <543024.rc3833057860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543024#discussion_r3913883708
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

In buildMavenPackage i need src for fetching the gitlab repo so i can't change it.
