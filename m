From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fava-dashboards: init at 1.2.0
Date: Tue, 18 Nov 2025 22:06:56 +0000
Message-ID: <461703.rc2539770274@nixpkgs.nixlore.dev>
In-Reply-To: <461703.patch.0d3036c38f5f@nixpkgs.nixlore.dev>
References: <461703@nixpkgs.nixlore.dev> <461703.patch.0d3036c38f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461703#discussion_r2539770274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "fava-dashboards";
> +  version = "1.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "andreasgerstmayr";
> +    repo = "fava-dashboards";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
