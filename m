From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] objection: init at 1.12.3
Date: Tue, 17 Feb 2026 00:04:35 +0000
Message-ID: <436279.rc2814431106@nixpkgs.nixlore.dev>
In-Reply-To: <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev> <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279#discussion_r2814431106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litecli/default.nix b/pkgs/development/python-modules/litecli/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pygments
> +    prompt-toolkit
> +    sqlparse
> +    configobj
> +    cli-helpers
> +  ];
> +
> +  doCheck = false;

Why not run the tests https://github.com/dbcli/litecli/tree/main/tests ?
