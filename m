From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.logbook: add typing-extensions dependency
Date: Tue, 14 Jul 2026 17:26:37 +0000
Message-ID: <541884.rc3581227879@nixpkgs.nixlore.dev>
In-Reply-To: <541884.patch.fc51b99bfd6b@nixpkgs.nixlore.dev>
References: <541884@nixpkgs.nixlore.dev> <541884.patch.fc51b99bfd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541884#discussion_r3581227879
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
> @@ -34,6 +35,10 @@ buildPythonPackage (finalAttrs: {
>      setuptools-rust
>    ];
>  
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
and please put this right above `optional-dependencies`
