From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavezofphear: init at 0.6.2
Date: Tue, 30 Dec 2025 00:20:06 +0000
Message-ID: <446633.rc2651980366@nixpkgs.nixlore.dev>
In-Reply-To: <446633.patch.a04d83bdbea9@nixpkgs.nixlore.dev>
References: <446633@nixpkgs.nixlore.dev> <446633.patch.a04d83bdbea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446633#discussion_r2651980366
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavezofphear/package.nix b/pkgs/by-name/ca/cavezofphear/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "cavezofphear";
> +  version = "0.6.1";
> +
> +  src = fetchgit {
> +    url = "https://github.com/AMDmi3/cavezofphear";
> +    tag = finalAttrs.version;
> +    hash = "sha256-MWZZr1s6QvKHlmD2AjWJWkNwBdAKY8zimt6ydrd6C7s=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "AMDmi3";
    repo = "cavezofphear";
    tag = finalAttrs.version;
    hash = "sha256-MW1w/XYleG29vm51F2ObiuoJUL0RhQ/kVSgtFdKP8IM=";
  };
```
