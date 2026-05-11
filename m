From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar: init at v0.3.0
Date: Mon, 11 May 2026 03:43:21 +0000
Message-ID: <518813.rc3216243052@nixpkgs.nixlore.dev>
In-Reply-To: <518813.patch.f783cf8de620@nixpkgs.nixlore.dev>
References: <518813@nixpkgs.nixlore.dev> <518813.patch.f783cf8de620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518813#discussion_r3216243052
X-GitHub-Login: ethancedwards8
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

nice work, any way to run `sonar --version`? if so, could you add a https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
