From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencascade-occt: move 404-ing src to github
Date: Sat, 20 Dec 2025 20:18:37 +0000
Message-ID: <472228.rc2637313892@nixpkgs.nixlore.dev>
In-Reply-To: <472228.patch.3d6720791282@nixpkgs.nixlore.dev>
References: <472228@nixpkgs.nixlore.dev> <472228.patch.3d6720791282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472228#discussion_r2637313892
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7932,10 +7928,11 @@ with pkgs;
> [...]
> -    src = fetchurl {
> -      name = "occt-${commit}.tar.gz";
> -      url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
> -      hash = "sha256-n3KFrN/mN1SVXfuhEUAQ1fJzrCvhiclxfEIouyj9Z18=";
> +    src = fetchFromGitHub {
> +      owner = "Open-Cascade-SAS";
> +      repo = "OCCT";
> +      tag = commit;

```suggestion
      tag = "V7_6_2";
```
