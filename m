From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocotb-bus: 0.2.1 -> unstable-2025-11-03
Date: Tue, 04 Nov 2025 16:30:58 +0000
Message-ID: <458167.rc2491214085@nixpkgs.nixlore.dev>
In-Reply-To: <458167.patch.0c1da552f30d@nixpkgs.nixlore.dev>
References: <458167@nixpkgs.nixlore.dev> <458167.patch.0c1da552f30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458167#discussion_r2491214085
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb-bus/default.nix b/pkgs/development/python-modules/cocotb-bus/default.nix
> @@ -1,24 +1,21 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "a197aa4b0e0ad28469c8877b41b3fb2ec0206da9f491b9276d1578ce6dd8aa8d";
> +  src = fetchFromGitHub {
> +    owner = "cocotb";
> +    repo = "cocotb-bus";
> +    rev = "master";

this should be a particular commit hash, not master

```
rev = "c53c6024391fa02263969b02a0e0de5a22974cfc";
```
