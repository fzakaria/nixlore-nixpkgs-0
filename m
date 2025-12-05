From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sagemaker-mlflow: 0.1.1 -> .0.2.0
Date: Fri, 05 Dec 2025 00:30:12 +0000
Message-ID: <467110.rc2591026300@nixpkgs.nixlore.dev>
In-Reply-To: <467110.patch.4a9872f96faf@nixpkgs.nixlore.dev>
References: <467110@nixpkgs.nixlore.dev> <467110.patch.4a9872f96faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467110#discussion_r2591026300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sagemaker-mlflow/default.nix b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
> @@ -17,21 +17,16 @@
>  
>  buildPythonPackage rec {
>    pname = "sagemaker-mlflow";
> -  version = "0.1.1";
> +  version = ".0.2.0";

```
❯ nom-build -A python3Packages.sagemaker-mlflow
these 2 derivations will be built:
  /nix/store/03iq0zlxiq88s0g1p15bdypin4cy5hky-source.drv
  /nix/store/5v36wk5xc41kcizz5sdyl5h896cn2rhs-python3.13-sagemaker-mlflow-.0.2.0.drv
source> building '/nix/store/03iq0zlxiq88s0g1p15bdypin4cy5hky-source.drv'
source> 
source> trying https://github.com/aws/sagemaker-mlflow/archive/refs/tags/v.0.2.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
source> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
source> Warning: left.
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
```
