From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.lwt=5Freact:_1.1.5_=E2=86=92_1.2.?= =?utf-8?q?0?=
Date: Mon, 24 Nov 2025 09:41:58 +0000
Message-ID: <463776.rc2555454560@nixpkgs.nixlore.dev>
In-Reply-To: <463776.patch.83e5ba6ec427@nixpkgs.nixlore.dev>
References: <463776@nixpkgs.nixlore.dev> <463776.patch.83e5ba6ec427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463776#discussion_r2555454560
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt_react/default.nix b/pkgs/development/ocaml-modules/lwt_react/default.nix
> @@ -8,15 +8,13 @@
> [...]
> +  version = "1.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "ocsigen";
>      repo = "lwt";
> -    rev = "5.5.0";
> -    sha256 = "sha256:1jbjz2rsz3j56k8vh5qlmm87hhkr250bs2m3dvpy9vsri8rkzj9z";
> +    rev = "5.6.0";

```suggestion
    tag = "5.6.0";
```
