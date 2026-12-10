From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Thu, 10 Dec 2026 06:53:19 +0000
Message-ID: <599253.rc4868602605@nixpkgs.nixlore.dev>
In-Reply-To: <599253.rc4859259676@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.rc4859259676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4868602605
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix b/pkgs/development/python-modules/keeper-secrets-manager-core/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    certifi
> +    cryptography
> +    idna
> +    requests
> +    urllib3
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

This isn't a CLI this is a library.
