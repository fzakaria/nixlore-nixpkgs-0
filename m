From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Sun, 24 May 2026 17:12:50 +0000
Message-ID: <523484.rc3295021147@nixpkgs.nixlore.dev>
In-Reply-To: <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3295021147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -376,60 +375,37 @@ let
> [...]
> -          "test_shell_code_example_rendering"
> -          "test_unique_together_condition"
> -          "test_unique_together_with_source"
> -        ];
> -
> -        pythonImportsCheck = [ "rest_framework" ];
> -      };
> +      # aiounittest is a test-only dependency of twilio and is not compatible with Python 3.14.

Let's fix that in the twilio package instead.
