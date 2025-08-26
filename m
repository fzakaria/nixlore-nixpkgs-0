From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygls: pin at 1.3.1, init at 2.0.0a1
Date: Tue, 26 Aug 2025 14:01:32 +0000
Message-ID: <436449.rc2301105908@nixpkgs.nixlore.dev>
In-Reply-To: <436449.patch.3ae3212f9fbd@nixpkgs.nixlore.dev>
References: <436449@nixpkgs.nixlore.dev> <436449.patch.3ae3212f9fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436449#discussion_r2301105908
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls-2/default.nix b/pkgs/development/python-modules/pygls-2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pythonOlder,
> +  typeguard,
> +  websockets,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pygls";
> +  version = "2.0.0a1";

```suggestion
  version = "2.0.0a6";
```
probably best to pick newest alpha then
