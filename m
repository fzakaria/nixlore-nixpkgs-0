From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Fri, 24 Apr 2026 09:14:58 +0000
Message-ID: <511825.rc3136672096@nixpkgs.nixlore.dev>
In-Reply-To: <511825.rc3135024881@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.rc3135024881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3136672096
X-GitHub-Login: PerchunPak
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

Replaced it with a derivation argument [here](https://github.com/NixOS/nixpkgs/compare/d98e8472227fcfe095fbc29ea7e02737d030f93c..436dd786a8db92074130ce7f4c2c084730785df8)
