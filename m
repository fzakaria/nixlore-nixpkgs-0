From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:27:17 +0000
Message-ID: <427071.rc2220241820@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220241820
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +  pname = "pike";
> +  version = "0-unstable-2025-07-19";
> +
> +  src = fetchFromGitHub {
> +    owner = "pikelang";
> +    repo = "Pike";
> +    rev = "cd6b13cfd317e1f4855d7ce042d13168c27ab7fc";
> +    sha256 = "sha256-t0D+3BiXpAUjuzufqBImA6x5IpzQU+Z6f+Ae4ldDWzU=";

```suggestion
    hash = "sha256-t0D+3BiXpAUjuzufqBImA6x5IpzQU+Z6f+Ae4ldDWzU=";
```
