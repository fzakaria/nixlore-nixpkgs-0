From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinchflat-ngx: init at 2026.10.15
Date: Thu, 15 Oct 2026 17:01:21 +0000
Message-ID: <573009.rc4285926438@nixpkgs.nixlore.dev>
In-Reply-To: <573009.patch.2a20171d212a@nixpkgs.nixlore.dev>
References: <573009@nixpkgs.nixlore.dev> <573009.patch.2a20171d212a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573009#discussion_r4285926438
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +beamPackages.mixRelease rec {
> +  pname = "pinchflat-ngx";
> +  version = "2026.9.28";
> +
> +  src = fetchFromGitHub {
> +    owner = "TheBadFella";
> +    repo = "Pinchflat-NGX";
> +    rev = version;

```suggestion
    tag = version;
```
