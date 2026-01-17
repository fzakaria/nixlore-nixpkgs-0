From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openziti's ziti and ziti-edge-tunnel programs
Date: Sat, 17 Jan 2026 02:04:41 +0000
Message-ID: <453502.rc2700543402@nixpkgs.nixlore.dev>
In-Reply-To: <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
References: <453502@nixpkgs.nixlore.dev> <453502.patch.adb9966a6ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453502#discussion_r2700543402
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/ziti-edge-tunnel/package.nix b/pkgs/by-name/zi/ziti-edge-tunnel/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  version = "1.7.12";
> +
> +  src = fetchFromGitHub {
> +    owner = "openziti";
> +    repo = "ziti-tunnel-sdk-c";
> +    rev = "64900406faec1f02f59b73e3cdfd7e8299c40c76";
> +    hash = "sha256-BOaXrttXDGAAzcGACpX9RQrlxTTdrU8IqdYJtZZY44o=";
> +    fetchSubmodules = true;

```suggestion
```

Looks like there are no git submodules in the repository: https://github.com/openziti/ziti-tunnel-sdk-c/blob/v1.7.12/.gitmodules
