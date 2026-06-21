From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shellbar: init at 1.9.0
Date: Sun, 21 Jun 2026 00:48:40 +0000
Message-ID: <533670.rc3447723018@nixpkgs.nixlore.dev>
In-Reply-To: <533670.patch.9b4956d2f728@nixpkgs.nixlore.dev>
References: <533670@nixpkgs.nixlore.dev> <533670.patch.9b4956d2f728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533670#discussion_r3447723018
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellbar/package.nix b/pkgs/by-name/sh/shellbar/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "shellbar";
> +  version = "1.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rendergraf";
> +    repo = "shellbar";
> +    rev = "v${version}";
> +    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

```suggestion
    hash = "sha256-2gVUEVS2Kw3HokJwifztcDE7Nhp8E4+exAK9p7X+1FQ=";
```
