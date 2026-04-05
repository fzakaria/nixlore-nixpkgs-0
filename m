From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wiim: init at 0.1.0
Date: Sun, 05 Apr 2026 19:14:14 +0000
Message-ID: <506849.rc3037242767@nixpkgs.nixlore.dev>
In-Reply-To: <506849.patch.6019bcd9324c@nixpkgs.nixlore.dev>
References: <506849@nixpkgs.nixlore.dev> <506849.patch.6019bcd9324c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506849#discussion_r3037242767
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wiim/default.nix b/pkgs/development/python-modules/wiim/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  # no tests in repository
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "wiim" ];
> +
> +  meta = {
> +    description = "A Python-based API interface for controlling and communicating with WiiM audio devices";

```suggestion
    description = "Python-based API interface for controlling and communicating with WiiM audio devices";
```
descriptions shouldn't start with an article
