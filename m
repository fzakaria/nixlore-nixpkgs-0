From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 20 Apr 2026 18:05:11 +0000
Message-ID: <503858.rc3112694225@nixpkgs.nixlore.dev>
In-Reply-To: <503858.rc3112639013@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.rc3112639013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3112694225
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
> @@ -0,0 +1,174 @@
> [...]
> +          ''
> +          + secretsReplacement.script;
> +        }
> +      ) secretsReplacements;
> +    };
> +
> +  testScript = ''
> +    import json

But it is not in the standard library.
