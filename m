From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tt-perf-report: init at 1.2.4
Date: Wed, 01 Jul 2026 10:51:49 +0000
Message-ID: <533431.rc3505238329@nixpkgs.nixlore.dev>
In-Reply-To: <533431.patch.cc5d8b5414cb@nixpkgs.nixlore.dev>
References: <533431@nixpkgs.nixlore.dev> <533431.patch.cc5d8b5414cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533431#discussion_r3505238329
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-perf-report/default.nix b/pkgs/development/python-modules/tt-perf-report/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    wheel
> +  ];
> +
> +  dependencies = [
> +    matplotlib
> +    pandas
> +  ];
> +

```suggestion

  pythonRelaxDeps = [ "matplotlib" ];

```
tt-perf-report requires precisely 3.10.9. This relaxes the requirement. (3.11 should be compatible)
