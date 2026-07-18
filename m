From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-component.hochwasserportal: init at 1.0.8
Date: Sat, 18 Jul 2026 17:02:14 +0000
Message-ID: <542228.rc3608794061@nixpkgs.nixlore.dev>
In-Reply-To: <542228.patch.fb4fb00531b4@nixpkgs.nixlore.dev>
References: <542228@nixpkgs.nixlore.dev> <542228.patch.fb4fb00531b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542228#discussion_r3608794061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lhpapi/default.nix b/pkgs/development/python-modules/lhpapi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stephan192";
> +    repo = "lhpapi";
> +    tag = "v${version}";
> +    hash = "sha256-Q9X1STaWWbWWy8wmCQ3Cx+z19+X3EcGl0u/Mmc49rAM=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
