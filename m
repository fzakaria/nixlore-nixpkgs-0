From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.just-playback: init at 0.1.8
Date: Thu, 09 Apr 2026 07:36:21 +0000
Message-ID: <507762.rc3056203396@nixpkgs.nixlore.dev>
In-Reply-To: <507762.patch.87748dcf3def@nixpkgs.nixlore.dev>
References: <507762@nixpkgs.nixlore.dev> <507762.patch.87748dcf3def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507762#discussion_r3056203396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/just-playback/default.nix b/pkgs/development/python-modules/just-playback/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "just-playback";
> +  version = "0.1.8";
> +  pyproject = true;
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/a4/2d/19ffa29233196f146dd98ffcfd3751b81e43efdd6274f5fac0bdd245038d/just_playback-0.1.8.tar.gz";
> +    sha256 = "sha256-5ZdHSfEPque7drPx43eaE2knWrF52HWdrifp8ptBA1A=";
> +  };

```nix
  src = fetchFromGitHub {
    owner = "cheofusi";
    repo = "just_playback";
    tag = "v${finalAttrs.version}";
    hash = "sha256-hUFi...4=";
  };
```
