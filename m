From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] globus-cli: init at 3.36.0
Date: Fri, 05 Sep 2025 22:53:07 +0000
Message-ID: <440141.rc2326189683@nixpkgs.nixlore.dev>
In-Reply-To: <440141.rc2326141672@nixpkgs.nixlore.dev>
References: <440141@nixpkgs.nixlore.dev> <440141.rc2326141672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440141#discussion_r2326189683
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    requests
> +    pyjwt
> +    cryptography
> +    packaging
> +    typing-extensions
> +
> +    pytestCheckHook
> +  ];

syntax is just `globus version` in this case.
