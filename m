From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltalake: 0.25.5 -> 1.1.2
Date: Fri, 05 Sep 2025 14:26:14 +0000
Message-ID: <440208.rc2325253836@nixpkgs.nixlore.dev>
In-Reply-To: <440208.patch.72c55a08cfbf@nixpkgs.nixlore.dev>
References: <440208@nixpkgs.nixlore.dev> <440208.patch.72c55a08cfbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440208#discussion_r2325253836
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltalake/default.nix b/pkgs/development/python-modules/deltalake/default.nix
> @@ -61,10 +62,14 @@ buildPythonPackage rec {
> [...]
> +    deprecated
> +    arro3-core
>      pytest-benchmark
>      pytest-cov-stub
>      pytest-mock
>      azure-storage-blob
> +    pyarrow
> +    pyarrow-hotfix

pyarrow-hotfix is no longer necessary with pyarrow > 14.0.0 (https://nvd.nist.gov/vuln/detail/CVE-2023-47248).
```suggestion
```
