From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.bubble-card: 3.0.4 -> 3.1.0
Date: Sun, 11 Jan 2026 15:26:47 +0000
Message-ID: <479038.rc2679729713@nixpkgs.nixlore.dev>
In-Reply-To: <479038.patch.bb2865b61ed9@nixpkgs.nixlore.dev>
References: <479038@nixpkgs.nixlore.dev> <479038.patch.bb2865b61ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479038#discussion_r2679729713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
> @@ -6,16 +6,16 @@
> [...]
>    pname = "bubble-card";
> -  version = "3.0.4";
> +  version = "3.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "Clooos";
>      repo = "Bubble-Card";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
