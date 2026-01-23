From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Fri, 23 Jan 2026 21:48:38 +0000
Message-ID: <482695.rc2722959884@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.6dcb33849f8f@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.6dcb33849f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2722959884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "0.2.2";
> +  pinnacle-src = fetchFromGitHub {
> +    owner = "pinnacle-comp";
> +    repo = "pinnacle";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
