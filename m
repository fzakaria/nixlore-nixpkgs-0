From: "prophetofxenu" <prophetofxenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Wed, 11 Feb 2026 15:49:13 +0000
Message-ID: <488386.rc2794042941@nixpkgs.nixlore.dev>
In-Reply-To: <488386.rc2794007882@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.rc2794007882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2794042941
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyedbglib/default.nix b/pkgs/development/python-modules/pyedbglib/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pyserial
> +  ];
> +
> +  nativeCheckInputs = [
> +    mock
> +    pytestCheckHook
> +  ]
> +  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;

Sorry, I removed this on one computer and then made subsequent fixes in another and forgot to pull before force pushing. Will fix it once GH is back.
