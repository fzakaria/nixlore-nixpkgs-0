From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount-periodic: init at 0.2.1
Date: Wed, 20 Aug 2025 16:08:06 +0000
Message-ID: <435313.rc2288638415@nixpkgs.nixlore.dev>
In-Reply-To: <435313.patch.3ff3aaa44437@nixpkgs.nixlore.dev>
References: <435313@nixpkgs.nixlore.dev> <435313.patch.3ff3aaa44437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435313#discussion_r2288638415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount-periodic/default.nix b/pkgs/development/python-modules/beancount-periodic/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dallaslu";
> +    repo = "beancount-periodic";
> +    tag = "v${version}";
> +    hash = "sha256-XuBDKG/iOS0gyfiwEEPjIckAbnfOKHjYwXW4CmUy8eA=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
