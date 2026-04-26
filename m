From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wacli: init at 0.20.0
Date: Sun, 26 Apr 2026 02:24:44 +0000
Message-ID: <496066.rc3142873697@nixpkgs.nixlore.dev>
In-Reply-To: <496066.patch.32ed477d6245@nixpkgs.nixlore.dev>
References: <496066@nixpkgs.nixlore.dev> <496066.patch.32ed477d6245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496066#discussion_r3142873697
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wacli/package.nix b/pkgs/by-name/wa/wacli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  subPackages = [ "cmd/wacli" ];
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

```
