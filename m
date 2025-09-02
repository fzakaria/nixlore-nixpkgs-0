From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] liboprf: 0.8.0 -> 0.9.2; python313Packages.ble-serial: init at 3.0.0
Date: Tue, 02 Sep 2025 16:45:45 +0000
Message-ID: <439603.rc2316643010@nixpkgs.nixlore.dev>
In-Reply-To: <439603.patch.9fb9c969033e@nixpkgs.nixlore.dev>
References: <439603@nixpkgs.nixlore.dev> <439603.patch.9fb9c969033e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439603#discussion_r2316643010
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ble-serial/default.nix b/pkgs/development/python-modules/ble-serial/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "ble-serial";
> +  version = "3.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Jakeler";
> +    repo = "ble-serial";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
