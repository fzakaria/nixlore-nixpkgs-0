From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asynch: init at 0.4.0
Date: Tue, 01 Sep 2026 11:36:58 +0000
Message-ID: <558749.rc3903693591@nixpkgs.nixlore.dev>
In-Reply-To: <558749.patch.64f1825814e7@nixpkgs.nixlore.dev>
References: <558749@nixpkgs.nixlore.dev> <558749.patch.64f1825814e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558749#discussion_r3903693591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asynch/default.nix b/pkgs/development/python-modules/asynch/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  version = "0.3.1";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "long2ice";
> +    repo = "asynch";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
