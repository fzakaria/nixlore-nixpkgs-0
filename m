From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Thu, 28 Aug 2025 20:42:37 +0000
Message-ID: <438016.rc2308501155@nixpkgs.nixlore.dev>
In-Reply-To: <438016@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2308501155
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -26,8 +27,8 @@ buildPythonPackage {
>    src = fetchFromGitHub {
>      owner = "pysam-developers";
>      repo = "pysam";
> -    rev = "0eae5be21ac3ab3ac7aa770a3931e2977e37b909";
> -    hash = "sha256-i8glYSpuCRNhNtK4i6eUrerz8daiMfY/YgDwgSuELbc=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
