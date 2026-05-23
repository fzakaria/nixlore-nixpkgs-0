From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidekeeper-cli: init at v2026.5.17.4
Date: Sat, 23 May 2026 21:07:36 +0000
Message-ID: <522094.rc3293483465@nixpkgs.nixlore.dev>
In-Reply-To: <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
References: <522094@nixpkgs.nixlore.dev> <522094.patch.13ab06516b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522094#discussion_r3293483465
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidekeeper-cli/package.nix b/pkgs/by-name/ti/tidekeeper-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "tidekeeper-cli";
> +  version = "v2026.5.17.4";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenNerdz";
> +    repo = "tidekeeper-cli";

```suggestion
    repo = "tidekeeper";
```

See above. The repo was renamed.
