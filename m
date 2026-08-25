From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyopenjtalk-plus: init at 0.4.1.post9, enable japanese support on piper-tts
Date: Tue, 25 Aug 2026 15:22:44 +0000
Message-ID: <556403.rc3854508610@nixpkgs.nixlore.dev>
In-Reply-To: <556403.patch.947cde199384@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev> <556403.patch.947cde199384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403#discussion_r3854508610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  pname = "pyopenjtalk-plus";
> +  version = "0.4.1.post9";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "tsukumijima";
> +    repo = "pyopenjtalk-plus";
> +    tag = "v0.4.1-post9";

```suggestion
    tag = "v${finalAttrs.version}";
```
