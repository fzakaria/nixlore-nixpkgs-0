From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sat, 25 Oct 2025 09:01:00 +0000
Message-ID: <453792.rc2462677736@nixpkgs.nixlore.dev>
In-Reply-To: <453792.patch.25b4acf2eacd@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.patch.25b4acf2eacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2462677736
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/affinegap/default.nix b/pkgs/development/python-modules/affinegap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "affinegap";
> +  version = "1.12";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

```suggestion
```
No need, we only support 3.10 at the earliest
