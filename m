From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov-cli: init at 0.5.3
Date: Thu, 19 Nov 2026 05:30:31 +0000
Message-ID: <584587.rc4624715840@nixpkgs.nixlore.dev>
In-Reply-To: <584587.rc4537647613@nixpkgs.nixlore.dev>
References: <584587@nixpkgs.nixlore.dev> <584587.rc4537647613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584587#discussion_r4624715840
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/ov-cli/package.nix b/pkgs/by-name/ov/ov-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Command-line client for the OpenViking context database";
> +    homepage = "https://github.com/volcengine/OpenViking";
> +    changelog = "https://github.com/volcengine/OpenViking/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;

This goes according to
https://github.com/volcengine/OpenViking/blob/4333d6cf9bb276798562abf9058566ee3715d841/crates/ov_cli/Cargo.toml#L8
https://github.com/volcengine/OpenViking/blob/main/crates/LICENSE
I will add a comment
