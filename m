From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qcad: 3.32.5.0 -> 3.32.6.0
Date: Sat, 14 Feb 2026 16:24:21 +0000
Message-ID: <489318.rc2807653535@nixpkgs.nixlore.dev>
In-Reply-To: <489318.patch.03b1e9e83df4@nixpkgs.nixlore.dev>
References: <489318@nixpkgs.nixlore.dev> <489318.patch.03b1e9e83df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489318#discussion_r2807653535
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qc/qcad/package.nix b/pkgs/by-name/qc/qcad/package.nix
> @@ -4,29 +4,22 @@
>    fetchFromGitHub,
>    installShellFiles,
>    pkg-config,
> -  qmake,
> -  qttools,
> +  libsForQt5,

```suggestion
  qt5,
```
here and bellow
