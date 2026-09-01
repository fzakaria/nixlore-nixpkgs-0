From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbc-parser-cpp: init at 0.5.0
Date: Tue, 01 Sep 2026 01:17:36 +0000
Message-ID: <555793.rc3899874657@nixpkgs.nixlore.dev>
In-Reply-To: <555793.patch.d5cce8e78953@nixpkgs.nixlore.dev>
References: <555793@nixpkgs.nixlore.dev> <555793.patch.d5cce8e78953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555793#discussion_r3899874657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbc-parser-cpp/package.nix b/pkgs/by-name/db/dbc-parser-cpp/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dbc-parser-cpp";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "LinuxDevon";
> +    repo = "dbc_parser_cpp";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
