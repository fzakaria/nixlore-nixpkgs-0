From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Fri, 21 Aug 2026 20:21:06 +0000
Message-ID: <501444.rc3833420676@nixpkgs.nixlore.dev>
In-Reply-To: <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3833420676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsrip/default.nix b/pkgs/development/python-modules/pgsrip/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  pname = "pgsrip";
> +  version = "0.1.12";
> +  pyproject = true;
> +
> +  __structuredAttrs = true;
> +
> +  disabled = pythonOlder "3.11";
> +

```suggestion
```
We do not have that anyhow.
