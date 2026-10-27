From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tork: init at 0.5.0
Date: Tue, 27 Oct 2026 08:48:13 +0000
Message-ID: <540992.rc4386641708@nixpkgs.nixlore.dev>
In-Reply-To: <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
References: <540992@nixpkgs.nixlore.dev> <540992.patch.b4aa41f868d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540992#discussion_r4386641708
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tork/package.nix b/pkgs/by-name/to/tork/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    # Tests fail with "mkdir /homeless-shelter: read-only file system" without a writable HOME.
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

```suggestion
  doInstallCheck = true;
  
  __darwinAllowLocalNetworking = true;
```
