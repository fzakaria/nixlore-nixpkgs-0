From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledfx: 2.0.111 -> 2.1.0
Date: Tue, 28 Oct 2025 21:36:00 +0000
Message-ID: <456585.rc2471114956@nixpkgs.nixlore.dev>
In-Reply-To: <456585.patch.e1426a5d767d@nixpkgs.nixlore.dev>
References: <456585@nixpkgs.nixlore.dev> <456585.patch.e1426a5d767d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456585#discussion_r2471114956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
> @@ -1,19 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "LedFx";
> +    repo = "LedFx";
> +    tag = "v2.1.0";
> +    hash = "sha256-N9EHK0GVohFCjEKsm3g4h+4XWfzZO1tzdd2z5IN1YjI=";
>    };
>  
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
