From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Sat, 17 Jan 2026 02:06:50 +0000
Message-ID: <453502.rc2700544684@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r2700544684
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +}:
> +let
> +  ziti_sdk_src = fetchFromGitHub {
> +    owner = "openziti";
> +    repo = "ziti-sdk-c";
> +    rev = "c19242f330a4c9b1fcfb0db6bcc2e4313c2d2115";
> +    hash = "sha256-Te5EFk3GjVFZzI68WKp7A8R83fVikcxsysu+D+lLyvg=";
> +    fetchSubmodules = true;

```suggestion
```

Same here, the ziti-sdk-c repository doesn't contain any Git submodules.
