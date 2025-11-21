From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuffed: init at 0.13.2
Date: Fri, 21 Nov 2025 10:48:23 +0000
Message-ID: <463547.rc2549351571@nixpkgs.nixlore.dev>
In-Reply-To: <463547.patch.2a4cf2bdd13c@nixpkgs.nixlore.dev>
References: <463547@nixpkgs.nixlore.dev> <463547.patch.2a4cf2bdd13c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463547#discussion_r2549351571
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chuffed/package.nix b/pkgs/by-name/ch/chuffed/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "chuffed";
> +  version = "0.13.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "chuffed";
> +    repo = "chuffed";
> +    rev = "0.13.2";

```suggestion
    tag = finalAttrs.version;
```
it's more convenient to reuse repeating value
