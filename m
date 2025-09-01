From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: init at 4.2.0 (package only)
Date: Mon, 01 Sep 2025 21:16:31 +0000
Message-ID: <439308.rc2314576596@nixpkgs.nixlore.dev>
In-Reply-To: <439308.patch.ab29c8ea7176@nixpkgs.nixlore.dev>
References: <439308@nixpkgs.nixlore.dev> <439308.patch.ab29c8ea7176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439308#discussion_r2314576596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +  systemdMinimal,
> +  wireguard-tools,
> +}:
> +let
> +  tunnelblickSrc = fetchFromGitHub {
> +    owner = "Tunnelblick";
> +    repo = "Tunnelblick";
> +    rev = "v8.0";

```suggestion
    tag = "v8.0";
```
