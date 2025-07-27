From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.wirelesstagpy: init at 0.8.1
Date: Sun, 27 Jul 2025 06:56:17 +0000
Message-ID: <428769.rc2233794685@nixpkgs.nixlore.dev>
In-Reply-To: <428769.patch.aa1953e8fa18@nixpkgs.nixlore.dev>
References: <428769@nixpkgs.nixlore.dev> <428769.patch.aa1953e8fa18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428769#discussion_r2233794685
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wirelesstagpy/default.nix b/pkgs/development/python-modules/wirelesstagpy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "wirelesstagpy";
> +  version = "0.8.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sergeymaysak";
> +    repo = pname;

```suggestion
    repo = "wirelesstagpy";
```
do not rely on repo and program names matching
