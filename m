From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chipwhisperer: init at 5.7.0
Date: Sat, 25 Oct 2025 08:38:22 +0000
Message-ID: <454070.rc2462667209@nixpkgs.nixlore.dev>
In-Reply-To: <454070.patch.70285b8aaa8d@nixpkgs.nixlore.dev>
References: <454070@nixpkgs.nixlore.dev> <454070.patch.70285b8aaa8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454070#discussion_r2462667209
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "newaetech";
> +    repo = "chipwhisperer";
> +    tag = version;
> +    hash = "sha256-C7QP044QEP7vmz1lMseLtMTYoKn5SoFV/q9URY7yQ6I=";
> +  };
> +
> +  disable = pythonAtLeast "3.9";

```suggestion
```
