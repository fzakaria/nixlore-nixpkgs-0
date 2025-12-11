From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_mlc:_3.9a_=E2=86=92_3.12?=
Date: Thu, 11 Dec 2025 20:11:11 +0000
Message-ID: <467387.rc2611925867@nixpkgs.nixlore.dev>
In-Reply-To: <467387.rc2611014842@nixpkgs.nixlore.dev>
References: <467387@nixpkgs.nixlore.dev> <467387.rc2611014842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467387#discussion_r2611925867
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlc/package.nix b/pkgs/by-name/ml/mlc/package.nix
> @@ -19,19 +20,22 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "${finalAttrs.meta.mainProgram} --help";
> +    version = "v${finalAttrs.version}";
> +  };
>  
> -  meta = with lib; {
> +  meta = with lib; rec {

567e8dfd8eddc5468e6380fc563ab8a27422ab1d seems to have already update that so np :)
