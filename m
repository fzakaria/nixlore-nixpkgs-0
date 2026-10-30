From: "pgattic" <pgattic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Fri, 30 Oct 2026 17:08:06 +0000
Message-ID: <580999.rc4426346833@nixpkgs.nixlore.dev>
In-Reply-To: <580999.rc4426339534@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev> <580999.rc4426339534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#discussion_r4426346833
X-GitHub-Login: pgattic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ jdk25 ]}
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck˙

```suggestion
    runHook preInstallCheck
```
