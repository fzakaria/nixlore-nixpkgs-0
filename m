From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nanomq:_0.24.11_=E2=86=92_0.25.6?=
Date: Thu, 20 Aug 2026 23:11:49 +0000
Message-ID: <512491.rc3826053503@nixpkgs.nixlore.dev>
In-Reply-To: <512491.rc3129965766@nixpkgs.nixlore.dev>
References: <512491@nixpkgs.nixlore.dev> <512491.rc3129965766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512491#discussion_r3826053503
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanomq/package.nix b/pkgs/by-name/na/nanomq/package.nix
> @@ -135,9 +135,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ sikmir ];
>      platforms = lib.platforms.unix;
> -    knownVulnerabilities = [

You are right, moved back
