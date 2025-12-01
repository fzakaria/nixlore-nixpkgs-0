From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] external-editor-revived: init at 1.2.0
Date: Mon, 01 Dec 2025 18:54:07 +0000
Message-ID: <450497.rc2578259808@nixpkgs.nixlore.dev>
In-Reply-To: <450497.patch.7db13770c99b@nixpkgs.nixlore.dev>
References: <450497@nixpkgs.nixlore.dev> <450497.patch.7db13770c99b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450497#discussion_r2578259808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/external-editor-revived/package.nix b/pkgs/by-name/ex/external-editor-revived/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "external-editor-revived";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Frederick888";
> +    repo = "external-editor-revived";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
