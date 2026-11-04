From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: Add updateScript
Date: Wed, 04 Nov 2026 16:04:07 +0000
Message-ID: <479718.rc4469959786@nixpkgs.nixlore.dev>
In-Reply-To: <479718.patch.3d9f265b4105@nixpkgs.nixlore.dev>
References: <479718@nixpkgs.nixlore.dev> <479718.patch.3d9f265b4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479718#discussion_r4469959786
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -15,21 +15,17 @@
> [...]
>    version = "1.5.0-beta.12";
>  
>    src = fetchFromGitHub {
> -    repo = "StreamController";
>      owner = "StreamController";
> -    inherit rev;
> +    repo = "StreamController";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
