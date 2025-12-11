From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmotor: init at 0.6.1
Date: Thu, 11 Dec 2025 23:08:31 +0000
Message-ID: <469999.rc2612349493@nixpkgs.nixlore.dev>
In-Reply-To: <469999.patch.13ccc4e03208@nixpkgs.nixlore.dev>
References: <469999@nixpkgs.nixlore.dev> <469999.patch.13ccc4e03208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469999#discussion_r2612349493
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmotor/package.nix b/pkgs/by-name/op/openmotor/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  pname = "openmotor";
> +  version = "0.6.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "reilleya";
> +    repo = "openMotor";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
