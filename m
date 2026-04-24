From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Fri, 24 Apr 2026 01:56:03 +0000
Message-ID: <511825.rc3135024881@nixpkgs.nixlore.dev>
In-Reply-To: <511825.patch.6c6cee98a0f8@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.patch.6c6cee98a0f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3135024881
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix b/pkgs/by-name/ze/zellij/plugins/rust/zjstatus.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "zjstatus";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-sjMs63OaRhwCrl46v1A+K2EJdqnw63Pc7BMnHqiU790=";
> +  };
> +
> +  cargoHash = "sha256-jg7EpcA3o/Qdb1eIspZQI3TX3+7gc3YX+FB4l4FZX44=";
> +
> +  cargoBuildFlags = [ "--bin=${finalAttrs.pname}" ];

using pname like this is an antipattern and generally discouraged for various reasons (like overrides breaking the build)
