From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Fri, 23 Oct 2026 17:56:21 +0000
Message-ID: <572291.rc4362658621@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.dabcce9f7228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4362658621
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
> @@ -35,6 +35,6 @@ buildDotnetModule {
>      '';
>      license = lib.licenses.asl20;
>      maintainers = [ lib.maintainers.baloo ];
> -    broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin;
> +    broken = stdenv.hostPlatform.isDarwin;

If I bump the target framework to 8.0, it builds. This package probably needs updated. I doubt it builds on Linux either right now considering 5.0 was removed because it’s EOL.
