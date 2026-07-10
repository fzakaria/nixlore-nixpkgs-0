From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wtp: init at 2.10.3
Date: Fri, 10 Jul 2026 06:10:39 +0000
Message-ID: <539946.rc3556741280@nixpkgs.nixlore.dev>
In-Reply-To: <539946.rc3552263162@nixpkgs.nixlore.dev>
References: <539946@nixpkgs.nixlore.dev> <539946.rc3552263162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539946#discussion_r3556741280
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtp/package.nix b/pkgs/by-name/wt/wtp/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-zsSNo1MQgpvH3ZSd3kmvdIpOCVJgSu1/pYLltx/9dZg=";
> +
> +  subPackages = [ "cmd/wtp" ];
> +  __structuredAttrs = true;
> +
> +  checkFlags = [ "-skip=TestAddCommand_Integration" ];

Best to allow all tests to run when we can, thanks for adding this into the package.
