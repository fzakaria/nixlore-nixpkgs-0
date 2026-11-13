From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-marketplace: init at 5.1.1
Date: Fri, 13 Nov 2026 16:08:19 +0000
Message-ID: <576947.rc4565687052@nixpkgs.nixlore.dev>
In-Reply-To: <576947.patch.07f787e66d95@nixpkgs.nixlore.dev>
References: <576947@nixpkgs.nixlore.dev> <576947.patch.07f787e66d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576947#discussion_r4565687052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agent-marketplace/package.nix b/pkgs/by-name/ag/agent-marketplace/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  nativeCheckInputs = [ git ];

```suggestion
  nativeCheckInputs = [ gitMinimal ];
```
