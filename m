From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-metadata: init at 0.2.5
Date: Fri, 12 Sep 2025 07:30:17 +0000
Message-ID: <440675.rc2343269443@nixpkgs.nixlore.dev>
In-Reply-To: <440675.patch.16f76d30132c@nixpkgs.nixlore.dev>
References: <440675@nixpkgs.nixlore.dev> <440675.patch.16f76d30132c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440675#discussion_r2343269443
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-metadata/default.nix b/pkgs/development/python-modules/colcon-metadata/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "colcon-metadata";
> +  version = "0.2.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "colcon";
> +    repo = "colcon-metadata";
> +    tag = "0.2.5";

```suggestion
    tag = version;
```
