From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Sat, 13 Dec 2025 15:20:01 +0000
Message-ID: <470163.rc2616362698@nixpkgs.nixlore.dev>
In-Reply-To: <470163@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#discussion_r2616362698
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/python-ciel/package.nix b/pkgs/by-name/py/python-ciel/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pyproject = true;
> +
> +  build-system = [ poetry-core ];
> +
> +  src = fetchFromGitHub {
> +    owner = "fossi-foundation";
> +    repo = "ciel";
> +    rev = "${version}";

```suggestion
    tag = version;
```
