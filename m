From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Mon, 24 Aug 2026 07:40:14 +0000
Message-ID: <469112.rc3841491125@nixpkgs.nixlore.dev>
In-Reply-To: <469112.rc3839745363@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev> <469112.rc3839745363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#discussion_r3841491125
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hddtemp.nix b/nixos/tests/hddtemp.nix
> @@ -0,0 +1,31 @@
> [...]
> +          "/dev/sdb"
> +        ];
> +        extraArgs = [ "--listen=127.0.0.1" ];
> +      };
> +    };
> +
> +  # system build-only test, nothing to actually run
> +  testScript = ''

Indeed. So much for trusting Gemini summary in Google search.
Will give it a try
