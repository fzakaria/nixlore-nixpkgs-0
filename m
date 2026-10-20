From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjdk27: init at 27.0.1.1+4
Date: Tue, 20 Oct 2026 23:26:44 +0000
Message-ID: <565775.rc4331409925@nixpkgs.nixlore.dev>
In-Reply-To: <565775.patch.fbebead6c19a@nixpkgs.nixlore.dev>
References: <565775@nixpkgs.nixlore.dev> <565775.patch.fbebead6c19a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565775#discussion_r4331409925
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -76,13 +78,15 @@
> [...]
>    jdk-bootstrap ?
>      {
>        "8" = temurin-bin-8.__spliced.buildBuild or temurin-bin-8;
>        "11" = temurin-bin-11.__spliced.buildBuild or temurin-bin-11;
>        "17" = temurin-bin-17.__spliced.buildBuild or temurin-bin-17;
>        "21" = temurin-bin-21.__spliced.buildBuild or temurin-bin-21;
>        "25" = temurin-bin-25.__spliced.buildBuild or temurin-bin-25;
> +      "27" = temurin-bin-26.__spliced.buildBuild or temurin-bin-26;

Shouldn't this use `temurin-bin-27`?
