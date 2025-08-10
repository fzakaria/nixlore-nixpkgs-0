From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-git-prompt: init at 2.7.1-unstable-23-04-2025
Date: Sun, 10 Aug 2025 15:31:20 +0000
Message-ID: <432533.rc2265332851@nixpkgs.nixlore.dev>
In-Reply-To: <432533.patch.922f0e98a799@nixpkgs.nixlore.dev>
References: <432533@nixpkgs.nixlore.dev> <432533.patch.922f0e98a799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432533#discussion_r2265332851
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-git-prompt/package.nix b/pkgs/by-name/ba/bash-git-prompt/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  python3,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bash-git-prompt";
> +  version = "2.7.1-unstable-23-04-2025";

```suggestion
  version = "2.7.1-unstable-2025-04-23";
```
Year goes first
