From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywidevine: init at 1.9.0
Date: Tue, 11 Aug 2026 20:58:53 +0000
Message-ID: <547411.rc3761669399@nixpkgs.nixlore.dev>
In-Reply-To: <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
References: <547411@nixpkgs.nixlore.dev> <547411.patch.9c3b10882e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547411#discussion_r3761669399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywidevine/default.nix b/pkgs/development/python-modules/pywidevine/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    ./construct-2.10-compatibility.patch
> +  ];
> +
> +  build-system = [ poetry-core ];
> +
> +  dependencies = [
> +    click
> +    construct

That is a dep of pymp4 https://github.com/devine-dl/pywidevine/blob/4298db7546d3f9722fc136351f1aa5e6eee967da/uv.lock#L327

```suggestion
```
