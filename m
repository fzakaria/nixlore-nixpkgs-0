From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.sacremoses: 0.0.35 -> 0.1.1
Date: Tue, 17 Feb 2026 18:01:03 +0000
Message-ID: <491271.rc2818345855@nixpkgs.nixlore.dev>
In-Reply-To: <491271.patch.e60e61c60030@nixpkgs.nixlore.dev>
References: <491271@nixpkgs.nixlore.dev> <491271.patch.e60e61c60030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491271#discussion_r2818345855
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
> @@ -3,29 +3,29 @@
> [...]
> +    owner = "hplt-project";
>      repo = "sacremoses";
>      rev = version;
> -    sha256 = "1gzr56w8yx82mn08wax5m0xyg15ym4ri5l80gmagp8r53443j770";
> +    sha256 = "sha256-ked6/8oaGJwVW1jvpjrWtJYfr0GKUHdJyaEuzid/S3M=";
>    };
>  
>    propagatedBuildInputs = [

```suggestion
  build-system = [setuptools];
 
  dependencies = [
```
