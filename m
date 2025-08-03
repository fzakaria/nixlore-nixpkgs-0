From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Sun, 03 Aug 2025 05:36:42 +0000
Message-ID: <430510.rc2249532663@nixpkgs.nixlore.dev>
In-Reply-To: <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2249532663
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    py7zr
> +    python-unrar
> +    requests
> +    tenacity
> +    tqdm
> +  ];
> +
> +  meta = {

Sorry, I forgot this one. Since there aren't any tests, this just verifies that it is working.
```suggestion
  ];
 
 nativeInstallCheckInputs = [ versionCheckHook ];
 doInstallCheck = true;
 
 
  meta = {
```
