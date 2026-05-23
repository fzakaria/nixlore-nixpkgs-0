From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidekeeper-cli: init at v2026.5.17.4
Date: Sat, 23 May 2026 21:02:15 +0000
Message-ID: <522094.rc3293478028@nixpkgs.nixlore.dev>
In-Reply-To: <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
References: <522094@nixpkgs.nixlore.dev> <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522094#discussion_r3293478028
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidekeeper-cli/package.nix b/pkgs/by-name/ti/tidekeeper-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "tidekeeper-cli";
> +  version = "v2026.5.17.4";

```suggestion
  version = "2026.5.17.4";
```

See https://github.com/NixOS/nixpkgs/blob/55532ed09e74a950eb4bf1390cdc5e9d4549f2fb/pkgs/README.md#versioning
