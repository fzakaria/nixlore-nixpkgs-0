From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] key: 2.12.3 -> 3.0.0
Date: Sun, 26 Jul 2026 15:22:04 +0000
Message-ID: <545284.rc3652805865@nixpkgs.nixlore.dev>
In-Reply-To: <545284.rc3652786222@nixpkgs.nixlore.dev>
References: <545284@nixpkgs.nixlore.dev> <545284.rc3652786222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545284#discussion_r3652805865
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/key/package.nix b/pkgs/by-name/ke/key/package.nix
> @@ -91,11 +83,6 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> -  passthru.tests.version = testers.testVersion {

I restored the test, using the newer versionCheckHook.
