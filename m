From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Wed, 14 Oct 2026 14:26:54 +0000
Message-ID: <572291.rc4272079403@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4272079403
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix
> @@ -85,7 +85,7 @@ let
>    bazelSystem = if isDarwin then "darwin" else "linux";
>  
>    # on aarch64 Darwin, `uname -m` returns "arm64"
> -  bazelArch = if isDarwin && isAarch64 then "arm64" else stdenv.hostPlatform.parsed.cpu.name;
> +  bazelArch = if isDarwin then "arm64" else stdenv.hostPlatform.parsed.cpu.name;

Same as https://github.com/NixOS/nixpkgs/pull/572291/changes#r4272073789.
