From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beans: init at 0.4.0
Date: Wed, 28 Jan 2026 15:22:33 +0000
Message-ID: <481702.rc2737162915@nixpkgs.nixlore.dev>
In-Reply-To: <481702.patch.d62cb84da720@nixpkgs.nixlore.dev>
References: <481702@nixpkgs.nixlore.dev> <481702.patch.d62cb84da720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481702#discussion_r2737162915
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beans/package.nix b/pkgs/by-name/be/beans/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hmans";
> +    repo = "beans";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-JDw7zz/ZQnBz7hb5DsuBFgeBJJCl8/EhVp9Z3//ky0Y=";
> +  };
> +
> +  vendorHash = "sha256-6S+BihxnpZSifoR+JKhOomfGcPtgNc6XXoQhSmPRL2Q=";

```suggestion
  vendorHash = "sha256-6S+BihxnpZSifoR+JKhOomfGcPtgNc6XXoQhSmPRL2Q=";
  
  ldflags = [
    "-s"
  ];
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
