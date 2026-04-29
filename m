From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Wed, 29 Apr 2026 01:48:34 +0000
Message-ID: <514306.rc3158176565@nixpkgs.nixlore.dev>
In-Reply-To: <514306.rc3155743563@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.rc3155743563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3158176565
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +    sqlalchemy = [
> +      # prefect-sqlalchemy
> +    ];
> +  };
> +
> +  makeWrapperArgs = [
> +    # Add the installed directories to the python path so the worker can find them
> +    "--prefix PYTHONPATH : ${makePythonPath finalAttrs.passthru.dependencies}"

This is carried over from before and I don't really have an idea.  I'll remove these if NixOS tests still work.
