From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: 3.3.1 -> 3.3.2
Date: Fri, 23 Jan 2026 10:25:20 +0000
Message-ID: <482880.rc2720622076@nixpkgs.nixlore.dev>
In-Reply-To: <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
References: <482880@nixpkgs.nixlore.dev> <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482880#discussion_r2720622076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wargus/stratagus.nix b/pkgs/by-name/wa/wargus/stratagus.nix
> @@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
>    ];
>    cmakeFlags = [
>      "-DCMAKE_CXX_FLAGS=-Wno-error=format-overflow"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

We should use substituteInPlace or a patch here, too, to notice when we can remove this again.
