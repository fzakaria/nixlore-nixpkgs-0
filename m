From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Mon, 09 Feb 2026 19:49:13 +0000
Message-ID: <481927.rc2784227701@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2784227701
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/pdfding/basic.nix b/nixos/tests/web-apps/pdfding/basic.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +        # enable mailpit
> +        services.mailpit.instances.default = { };
> +      };
> +  };
> +
> +  # Tests the most basic user functionality expected from pdfding
> +  # heavy e2e test suite is ran on e2e.nix

```suggestion
  # Test the most basic user functionality expected from pdfding.
  # Heavy e2e test suite is implemented in e2e.nix
```
