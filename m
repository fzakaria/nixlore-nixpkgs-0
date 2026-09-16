From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 06:10:19 +0000
Message-ID: <558704.rc4022994933@nixpkgs.nixlore.dev>
In-Reply-To: <558704.patch.23845e8e4ce6@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev> <558704.patch.23845e8e4ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#discussion_r4022994933
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilihud/package.nix b/pkgs/by-name/bi/bilihud/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    "bilihud.platform.layer_shell"
> +    "PyQt6.QtMultimedia"
> +    "PyQt6.QtSvg"
> +  ];
> +
> +  nativeCheckInputs = [ desktop-file-utils ];
> +  doCheck = true;
> +  installCheckPhase = ''

Should be this?

```suggestion
  nativeInstallCheckInputs = [ desktop-file-utils ];
  doInstallCheck = true;
  installCheckPhase = ''
```
