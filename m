From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sheets: init at 0.1.0
Date: Sun, 05 Apr 2026 18:49:20 +0000
Message-ID: <506773.rc3037216900@nixpkgs.nixlore.dev>
In-Reply-To: <506773.patch.4e9180f41db6@nixpkgs.nixlore.dev>
References: <506773@nixpkgs.nixlore.dev> <506773.patch.4e9180f41db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506773#discussion_r3037216900
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sheets/package.nix b/pkgs/by-name/sh/sheets/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Terminal based spreadsheet tool";
> +    homepage = "https://github.com/maaslalani/sheets";
> +    changelog = "https://github.com/maaslalani/sheets/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

must add a maintainer. the maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
