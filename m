From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spec-kit: init at 0.0.86
Date: Wed, 12 Nov 2025 08:18:00 +0000
Message-ID: <460846.rc2517342013@nixpkgs.nixlore.dev>
In-Reply-To: <460846.patch.c36a304f5981@nixpkgs.nixlore.dev>
References: <460846@nixpkgs.nixlore.dev> <460846.patch.c36a304f5981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460846#discussion_r2517342013
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spec-kit/package.nix b/pkgs/by-name/sp/spec-kit/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "spec-kit";
> +  version = "0.0.79";
> +
> +  src = fetchFromGitHub {
> +    owner = "github";
> +    repo = "spec-kit";
> +    rev = "e6d6f3cdee99752baee578896797400a72430ec0";

```suggestion
    tag = "v${version}";
```
