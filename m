From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: support prowl component
Date: Mon, 24 Nov 2025 01:45:20 +0000
Message-ID: <464430.rc2554486480@nixpkgs.nixlore.dev>
In-Reply-To: <464430.patch.a0dc8c2e0100@nixpkgs.nixlore.dev>
References: <464430@nixpkgs.nixlore.dev> <464430.patch.a0dc8c2e0100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464430#discussion_r2554486480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    pytest-cov-stub
> +    pytestCheckHook
> +    respx
> +  ]
> +  ++ lib.concatLists (lib.attrValues optional-dependencies);
> +
> +  # tests fail without this
> +  pytestFlags = [ "-v" ];

@mweinelt Any idea why this might be the case?
