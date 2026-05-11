From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar: init at v0.3.0
Date: Mon, 11 May 2026 04:20:17 +0000
Message-ID: <518813.rc3216333778@nixpkgs.nixlore.dev>
In-Reply-To: <518813.rc3216243052@nixpkgs.nixlore.dev>
References: <518813@nixpkgs.nixlore.dev> <518813.rc3216243052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518813#discussion_r3216333778
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar/package.nix b/pkgs/by-name/so/sonar/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-ucOIFws3fo94o5ziJDn8ldgWkpAuiUqW8A+MQdPNy3c=";
> +  };
> +
> +  vendorHash = "sha256-komX1AmHt2NoF1x6xsNa2RFkfVzOXfYEMPhT0zwMxjw=";
> +
> +  ldflags = [ "-s" ];
> +

Oh, yes, thank you!

Its, typical GO, so we can pass our own version tag via the linker and check for it.
