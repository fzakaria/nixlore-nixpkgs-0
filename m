From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: 4.6.0 -> 4.7.2
Date: Wed, 30 Sep 2026 11:04:52 +0000
Message-ID: <568572.rc4143862751@nixpkgs.nixlore.dev>
In-Reply-To: <568572.patch.9f91ae17eebc@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev> <568572.patch.9f91ae17eebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572#discussion_r4143862751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
> @@ -39,16 +40,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    propagatedBuildInputs = with python3Packages; [

```suggestion
  build-system = [ python3Packages.setuptools ];

  dependencies = with python3Packages; [
```
