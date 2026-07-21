From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.2.1
Date: Tue, 21 Jul 2026 08:35:40 +0000
Message-ID: <542504.rc3620620547@nixpkgs.nixlore.dev>
In-Reply-To: <542504.rc3615577466@nixpkgs.nixlore.dev>
References: <542504@nixpkgs.nixlore.dev> <542504.rc3615577466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542504#discussion_r3620620547
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dspy/default.nix b/pkgs/development/python-modules/dspy/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    datamodel-code-generator
> +    pillow
> +  ];
> +
> +  # skip tests that need network access
> +  preCheck = ''
> +    rm tests/signatures/test_adapter_image.py
> +  '';

Thanks! My search-fu somehow failed me when I searched for a way to _skip_ test files. Will make sure to read up on these docs.
