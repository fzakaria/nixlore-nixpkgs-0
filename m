From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-of-empires: init at 1.4.5
Date: Thu, 23 Apr 2026 23:32:33 +0000
Message-ID: <498713.rc3134545541@nixpkgs.nixlore.dev>
In-Reply-To: <498713.patch.64e0487263a5@nixpkgs.nixlore.dev>
References: <498713@nixpkgs.nixlore.dev> <498713.patch.64e0487263a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498713#discussion_r3134545541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agent-of-empires/package.nix b/pkgs/by-name/ag/agent-of-empires/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  commonArgs = {
> +    inherit version src;
> +    cargoHash = "sha256-Ic0QncAIcWPMpfYAfEx3x8m41pZcbWyQJJ/2dVu/WMQ=";
> +    nativeBuildInputs = [
> +      pkg-config
> +      installShellFiles
> +    ];
> +    nativeCheckInputs = [ git ];

```suggestion
    nativeCheckInputs = [ gitMinimal ];
```
