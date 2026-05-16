From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Sat, 16 May 2026 21:45:17 +0000
Message-ID: <519117.rc3253588318@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3253588318
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  pname = "gpu-screen-recorder-ui";
> +  version = "1.11.8";
> +
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
> +    tag = finalAttrs.version;
> +    hash = "sha256-wDoeDiUAQHggJr3qaRoY5Q3Hw4JuuZ7Etw/Up6Ypp/o=";
> +  };

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "gpu-screen-recorder-ui";
  version = "1.12.2";

  src = fetchgit {
    url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
    tag = finalAttrs.version;
    hash = "sha256-9hm5Guv+C1++hVmJ43xw9SkyqDv8hJk3SNEImbulLOs=";
  };
```
