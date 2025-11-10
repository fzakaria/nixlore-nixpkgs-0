From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Mon, 10 Nov 2025 18:47:23 +0000
Message-ID: <460098.rc2511608458@nixpkgs.nixlore.dev>
In-Reply-To: <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev> <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#discussion_r2511608458
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrsc-launcher/package.nix b/pkgs/by-name/op/openrsc-launcher/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "openrsc-launcher";
> +  version = "ORSC-5.29.0";
> +  src = fetchFromGitLab {
> +    owner = "openrsc";
> +    repo = "openrsc";
> +    tag = version;

```suggestion
  version = "5.29.0";
  src = fetchFromGitLab {
    owner = "openrsc";
    repo = "openrsc";
    tag = "ORSC-${version}";
```
