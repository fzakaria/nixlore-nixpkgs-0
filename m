From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Wed, 24 Dec 2025 21:26:29 +0000
Message-ID: <470774.rc2646273187@nixpkgs.nixlore.dev>
In-Reply-To: <470774.rc2646267215@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.rc2646267215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2646273187
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -300,7 +291,7 @@ stdenvNoCC.mkDerivation rec {
>        -Dintellij.build.skip.build.steps=mac_artifacts,mac_dmg,mac_sit,windows_exe_installer,windows_sign,repair_utility_bundle_step,sources_archive \
>        -Dintellij.build.unix.snaps=false \
>        --java-argfile-target=java_argfile \
> -      /build/source \
> +      $PWD \

(I also should've called out the missing quotes when it was `$(pwd)`; that should've been `"$(pwd)"` too. Sorry; if I'd thought to mention it, I could've avoided a round of review! Not that this is blocking.).
